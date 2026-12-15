using System.Net;
using System.Reflection;
using System.Text.Json;
using Xunit;

namespace Roamify.Tests;

/// <summary>
/// Drives every entry of spec/names.json through the client and checks the HTTP method, path, query and body
/// against spec/openapi.json. A new operation in the spec fails this test until its method exists.
/// </summary>
public class RoutesTests
{
    private const string PathValue = "id with space/and?slash";
    private const string StringValue = "a b&c/é";

    public static IEnumerable<object[]> Operations()
    {
        var spec = Spec.Load();
        foreach (var (resource, methods) in spec.Names)
        {
            foreach (var (method, operationId) in methods)
            {
                yield return new object[] { resource, method, operationId };
            }
        }
    }

    [Fact]
    public void SpecTablesCoverEveryOperation()
    {
        var spec = Spec.Load();
        var named = spec.Names.SelectMany(r => r.Value.Values).ToHashSet();
        Assert.Equal(spec.Operations.Keys.OrderBy(x => x), named.OrderBy(x => x));
    }

    [Fact]
    public void ClientHasExactlyTheResourcesAndMethodsOfNamesJson()
    {
        var spec = Spec.Load();
        var properties = typeof(RoamifyClient).GetProperties(BindingFlags.Public | BindingFlags.Instance)
            .Where(p => p.PropertyType.Name.EndsWith("Resource", StringComparison.Ordinal))
            .Select(p => p.Name)
            .OrderBy(x => x);
        Assert.Equal(spec.Names.Keys.Select(Pascal).OrderBy(x => x), properties);

        foreach (var (resource, methods) in spec.Names)
        {
            var type = typeof(RoamifyClient).GetProperty(Pascal(resource))!.PropertyType;
            var actual = type.GetMethods(BindingFlags.Public | BindingFlags.Instance | BindingFlags.DeclaredOnly)
                .Select(m => m.Name).Distinct().OrderBy(x => x);
            Assert.Equal(methods.Keys.Select(m => Pascal(m) + "Async").OrderBy(x => x), actual);
        }
    }

    [Theory]
    [MemberData(nameof(Operations))]
    public async Task CallsTheRightRoute(string resource, string method, string operationId)
    {
        var spec = Spec.Load();
        var operation = spec.Operations[operationId];
        var (client, handler, _) = TestClient.Create();
        handler.Respond(HttpStatusCode.OK, "{\"status\":\"success\"}");

        var resourceObject = typeof(RoamifyClient).GetProperty(Pascal(resource))!.GetValue(client)!;
        var candidates = resourceObject.GetType().GetMethods().Where(m => m.Name == Pascal(method) + "Async").ToList();
        Assert.NotEmpty(candidates);
        // With a body, use the plain-dictionary overload (the model overload is covered elsewhere).
        var target = candidates.FirstOrDefault(m => m.GetParameters().Any(p => p.Name == "body" && p.ParameterType == typeof(IDictionary<string, object?>)))
                     ?? candidates.Single();

        string expectedPath = operation.Path;
        var queryParts = new List<string>();
        var args = new List<object?>();
        foreach (var parameter in target.GetParameters())
        {
            if (parameter.Name == "query")
            {
                var query = Activator.CreateInstance(parameter.ParameterType)!;
                foreach (var specParam in operation.Query)
                {
                    var property = parameter.ParameterType.GetProperty(Pascal(specParam.Name));
                    Assert.True(property != null, $"{parameter.ParameterType.Name} has no property for query parameter '{specParam.Name}'");
                    var (value, encoded) = SampleValue(specParam.Type, property!.PropertyType);
                    property.SetValue(query, value);
                    queryParts.Add(specParam.Name + "=" + encoded);
                }

                args.Add(query);
            }
            else if (parameter.Name == "body")
            {
                args.Add(new Dictionary<string, object?> { ["probe"] = 1 });
            }
            else if (parameter.ParameterType == typeof(string))
            {
                Assert.Contains(parameter.Name!, operation.PathParams);
                expectedPath = expectedPath.Replace("{" + parameter.Name + "}", Uri.EscapeDataString(PathValue));
                args.Add(PathValue);
            }
            else
            {
                args.Add(parameter.HasDefaultValue ? parameter.DefaultValue : null);
            }
        }

        // Every query parameter of the spec is reachable, and every path parameter is a positional argument.
        Assert.Equal(operation.Query.Count > 0, target.GetParameters().Any(p => p.Name == "query"));
        Assert.Equal(operation.PathParams.Count, target.GetParameters().Count(p => operation.PathParams.Contains(p.Name!)));
        Assert.Equal(operation.HasBody, target.GetParameters().Any(p => p.Name == "body"));

        using (client)
        {
            await (Task)target.Invoke(resourceObject, args.ToArray())!;
        }

        var request = handler.Requests.Single();
        Assert.Equal(operation.Method, request.Method.Method);
        string expected = expectedPath + (queryParts.Count > 0 ? "?" + string.Join("&", queryParts) : string.Empty);
        Assert.Equal(expected, request.PathAndQuery);
        Assert.Equal(operation.HasBody ? "{\"probe\":1}" : null, request.Body);
    }

    private static (object Value, string Encoded) SampleValue(string type, Type clrType)
    {
        var underlying = Nullable.GetUnderlyingType(clrType) ?? clrType;
        return type switch
        {
            "integer" => (7, "7"),
            "number" => (1.5, "1.5"),
            "boolean" => (true, "true"),
            _ when underlying == typeof(string) => (StringValue, Uri.EscapeDataString(StringValue)),
            _ => throw new InvalidOperationException($"No sample for {type} / {clrType}"),
        };
    }

    internal static string Pascal(string name) => char.ToUpperInvariant(name[0]) + name.Substring(1);
}

internal sealed record SpecParam(string Name, string Type);

internal sealed record SpecOperation(string Method, string Path, List<string> PathParams, List<SpecParam> Query, bool HasBody);

internal sealed class Spec
{
    private static readonly Lazy<Spec> Instance = new(Read);

    public required Dictionary<string, Dictionary<string, string>> Names { get; init; }

    public required Dictionary<string, SpecOperation> Operations { get; init; }

    public static Spec Load() => Instance.Value;

    public static string SpecDirectory()
    {
        for (var dir = new DirectoryInfo(AppContext.BaseDirectory); dir != null; dir = dir.Parent)
        {
            var candidate = Path.Combine(dir.FullName, "spec");
            if (File.Exists(Path.Combine(candidate, "names.json")) && File.Exists(Path.Combine(candidate, "openapi.json")))
            {
                return candidate;
            }
        }

        throw new InvalidOperationException("spec/names.json not found above " + AppContext.BaseDirectory);
    }

    private static Spec Read()
    {
        var dir = SpecDirectory();
        using var names = JsonDocument.Parse(File.ReadAllText(Path.Combine(dir, "names.json")));
        using var openapi = JsonDocument.Parse(File.ReadAllText(Path.Combine(dir, "openapi.json")));

        var table = new Dictionary<string, Dictionary<string, string>>();
        foreach (var resource in names.RootElement.GetProperty("resources").EnumerateObject())
        {
            table[resource.Name] = resource.Value.EnumerateObject().ToDictionary(m => m.Name, m => m.Value.GetString()!);
        }

        var operations = new Dictionary<string, SpecOperation>();
        foreach (var path in openapi.RootElement.GetProperty("paths").EnumerateObject())
        {
            foreach (var op in path.Value.EnumerateObject())
            {
                if (op.Value.ValueKind != JsonValueKind.Object || !op.Value.TryGetProperty("operationId", out var id))
                {
                    continue;
                }

                var pathParams = new List<string>();
                var query = new List<SpecParam>();
                if (op.Value.TryGetProperty("parameters", out var parameters))
                {
                    foreach (var p in parameters.EnumerateArray())
                    {
                        string name = p.GetProperty("name").GetString()!;
                        string type = p.GetProperty("schema").TryGetProperty("type", out var t) ? t.GetString()! : "string";
                        if (p.GetProperty("in").GetString() == "path")
                        {
                            pathParams.Add(name);
                        }
                        else if (p.GetProperty("in").GetString() == "query")
                        {
                            query.Add(new SpecParam(name, type));
                        }
                    }
                }

                operations[id.GetString()!] = new SpecOperation(
                    op.Name.ToUpperInvariant(), path.Name, pathParams, query, op.Value.TryGetProperty("requestBody", out _));
            }
        }

        return new Spec { Names = table, Operations = operations };
    }
}

// Hand-written (listed in .openapi-generator-ignore).
#nullable enable
using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;

namespace Roamify
{
    /// <summary>Base class of the query-parameter objects (<c>EsimsListPackagesQuery</c> and so on). Unset properties are not sent.</summary>
    public abstract class RoamifyQuery
    {
        internal abstract void AddTo(QueryBuilder builder);

        /// <summary>The encoded query string, without the leading <c>?</c>.</summary>
        public override string ToString()
        {
            var builder = new QueryBuilder();
            AddTo(builder);
            return builder.ToString();
        }
    }

    /// <summary>Builds a query string with the API's parameter names.</summary>
    internal sealed class QueryBuilder
    {
        private readonly List<KeyValuePair<string, string>> _pairs = new List<KeyValuePair<string, string>>();

        public void Add(string name, string? value)
        {
            if (value != null)
            {
                _pairs.Add(new KeyValuePair<string, string>(name, value));
            }
        }

        public void Add(string name, int? value) => Add(name, value?.ToString(CultureInfo.InvariantCulture));

        public void Add(string name, double? value) => Add(name, value?.ToString("R", CultureInfo.InvariantCulture));

        public void Add(string name, bool? value) => Add(name, value.HasValue ? (value.Value ? "true" : "false") : null);

        public override string ToString()
        {
            var sb = new StringBuilder();
            foreach (var pair in _pairs)
            {
                if (sb.Length > 0)
                {
                    sb.Append('&');
                }

                sb.Append(Uri.EscapeDataString(pair.Key)).Append('=').Append(Uri.EscapeDataString(pair.Value));
            }

            return sb.ToString();
        }
    }
}

package roamify

import (
	"context"
	"encoding/json"
	"io"
	"net/http"
	"net/http/httptest"
	"net/url"
	"os"
	"reflect"
	"strings"
	"sync"
	"testing"
)

// The routes test reads the name table and the spec from the repository (../../spec), so an operation added to
// spec/names.json fails here until its method exists.

type specOperation struct {
	verb   string
	path   string
	params []specParam
	body   bool
}

type specParam struct {
	Name     string `json:"name"`
	In       string `json:"in"`
	Required bool   `json:"required"`
}

func loadNames(t *testing.T) map[string]map[string]string {
	t.Helper()
	data, err := os.ReadFile("../../spec/names.json")
	if err != nil {
		t.Fatal(err)
	}
	var names struct {
		Resources map[string]map[string]string `json:"resources"`
	}
	if err := json.Unmarshal(data, &names); err != nil {
		t.Fatal(err)
	}
	return names.Resources
}

func loadOperations(t *testing.T) map[string]specOperation {
	t.Helper()
	data, err := os.ReadFile("../../spec/openapi.json")
	if err != nil {
		t.Fatal(err)
	}
	var spec struct {
		Paths map[string]map[string]json.RawMessage `json:"paths"`
	}
	if err := json.Unmarshal(data, &spec); err != nil {
		t.Fatal(err)
	}
	ops := map[string]specOperation{}
	for path, methods := range spec.Paths {
		for verb, raw := range methods {
			switch verb {
			case "get", "post", "put", "delete", "patch":
			default:
				continue
			}
			var op struct {
				OperationID string          `json:"operationId"`
				Parameters  []specParam     `json:"parameters"`
				RequestBody json.RawMessage `json:"requestBody"`
			}
			if err := json.Unmarshal(raw, &op); err != nil {
				t.Fatal(err)
			}
			ops[op.OperationID] = specOperation{strings.ToUpper(verb), path, op.Parameters, len(op.RequestBody) > 0}
		}
	}
	return ops
}

func pascal(s string) string { return strings.ToUpper(s[:1]) + s[1:] }

// Sample values the routes test sends, chosen to need encoding.
const (
	samplePathValue  = "id/with space?&"
	sampleQueryValue = "a b&c=d/é"
)

var sampleSent = map[reflect.Kind]string{
	reflect.String:  sampleQueryValue,
	reflect.Int32:   "7",
	reflect.Float32: "1.5",
	reflect.Float64: "1.5",
	reflect.Bool:    "true",
}

func setSample(t *testing.T, field reflect.Value) {
	t.Helper()
	target := field
	if field.Kind() == reflect.Pointer {
		target = reflect.New(field.Type().Elem())
		field.Set(target)
		target = target.Elem()
	}
	switch target.Kind() {
	case reflect.String:
		target.SetString(sampleQueryValue)
	case reflect.Int32:
		target.SetInt(7)
	case reflect.Float32, reflect.Float64:
		target.SetFloat(1.5)
	case reflect.Bool:
		target.SetBool(true)
	default:
		t.Fatalf("no sample for a query field of kind %s", target.Kind())
	}
}

func kindOf(field reflect.Type) reflect.Kind {
	if field.Kind() == reflect.Pointer {
		return field.Elem().Kind()
	}
	return field.Kind()
}

type recordedRequest struct {
	method string
	url    *url.URL
	header http.Header
	body   []byte
}

func TestNamesTableMatchesTheSpecAndTheClient(t *testing.T) {
	names := loadNames(t)
	ops := loadOperations(t)
	c, err := New("key", WithBaseURL("http://127.0.0.1:9"))
	if err != nil {
		t.Fatal(err)
	}
	listed := map[string]bool{}
	client := reflect.ValueOf(c).Elem()
	for resource, methods := range names {
		field := client.FieldByName(pascal(resource))
		if !field.IsValid() {
			t.Errorf("Client has no resource %s for %q", pascal(resource), resource)
			continue
		}
		if field.Type().NumMethod() != len(methods) {
			t.Errorf("%s has %d methods, names.json lists %d", pascal(resource), field.Type().NumMethod(), len(methods))
		}
		for _, operationID := range methods {
			if _, ok := ops[operationID]; !ok {
				t.Errorf("names.json lists %s, which is not in the spec", operationID)
			}
			listed[operationID] = true
		}
	}
	for operationID := range ops {
		if !listed[operationID] {
			t.Errorf("the spec has %s, which names.json does not list", operationID)
		}
	}
}

func TestEveryRouteCallsTheRightMethodAndPath(t *testing.T) {
	names := loadNames(t)
	ops := loadOperations(t)

	var mu sync.Mutex
	var got []recordedRequest
	server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		body, _ := io.ReadAll(r.Body)
		mu.Lock()
		got = append(got, recordedRequest{r.Method, r.URL, r.Header.Clone(), body})
		mu.Unlock()
		w.Header().Set("Content-Type", "application/json")
		_, _ = w.Write([]byte(`{"status":"success"}`))
	}))
	defer server.Close()
	c, err := New("route-key", WithBaseURL(server.URL))
	if err != nil {
		t.Fatal(err)
	}
	contextType := reflect.TypeOf((*context.Context)(nil)).Elem()

	count, total := 0, 0
	for _, methods := range names {
		total += len(methods)
	}
	for resource, methods := range names {
		for method, operationID := range methods {
			name := pascal(resource) + "." + pascal(method)
			op := ops[operationID]
			t.Run(name, func(t *testing.T) {
				fn := reflect.ValueOf(c).Elem().FieldByName(pascal(resource)).MethodByName(pascal(method))
				if !fn.IsValid() {
					t.Fatalf("no method %s for %s", name, operationID)
				}
				var pathParams, queryParams []specParam
				for _, p := range op.params {
					switch p.In {
					case "path":
						pathParams = append(pathParams, p)
					case "query":
						queryParams = append(queryParams, p)
					}
				}

				ft := fn.Type()
				args := []reflect.Value{}
				usedPath, usedQuery, usedBody := 0, false, false
				expectedQuery := map[string]string{}
				for i := 0; i < ft.NumIn(); i++ {
					in := ft.In(i)
					if ft.IsVariadic() && i == ft.NumIn()-1 {
						break
					}
					switch {
					case in.Implements(contextType):
						args = append(args, reflect.ValueOf(context.Background()))
					case in.Kind() == reflect.String:
						usedPath++
						args = append(args, reflect.ValueOf(samplePathValue))
					case in.Kind() == reflect.Pointer && strings.HasSuffix(in.Elem().Name(), "Params"):
						usedQuery = true
						params := reflect.New(in.Elem())
						st := in.Elem()
						tags := map[string]bool{}
						for f := 0; f < st.NumField(); f++ {
							tag := st.Field(f).Tag.Get("query")
							tags[tag] = true
							setSample(t, params.Elem().Field(f))
							expectedQuery[tag] = sampleSent[kindOf(st.Field(f).Type)]
						}
						for _, q := range queryParams {
							if !tags[q.Name] {
								t.Errorf("%s has no field for query parameter %q", st.Name(), q.Name)
							}
						}
						if len(tags) != len(queryParams) {
							t.Errorf("%s has %d fields, the spec %d query parameters", st.Name(), len(tags), len(queryParams))
						}
						args = append(args, params)
					case in.Kind() == reflect.Struct:
						usedBody = true
						args = append(args, reflect.New(in).Elem())
					default:
						t.Fatalf("unexpected parameter type %s", in)
					}
				}
				if usedPath != len(pathParams) {
					t.Errorf("%d path arguments, the spec has %d path parameters", usedPath, len(pathParams))
				}
				if usedQuery != (len(queryParams) > 0) {
					t.Errorf("query parameters: method takes them %v, spec has %d", usedQuery, len(queryParams))
				}
				if usedBody != op.body {
					t.Errorf("request body: method takes one %v, spec has one %v", usedBody, op.body)
				}

				mu.Lock()
				got = nil
				mu.Unlock()
				out := fn.Call(args)
				if errValue := out[len(out)-1]; !errValue.IsNil() {
					t.Fatalf("call failed: %v", errValue.Interface())
				}
				mu.Lock()
				defer mu.Unlock()
				if len(got) != 1 {
					t.Fatalf("%d requests, want 1", len(got))
				}
				req := got[0]
				if req.method != op.verb {
					t.Errorf("method %s, want %s", req.method, op.verb)
				}
				wantPath := op.path
				for _, p := range pathParams {
					wantPath = strings.ReplaceAll(wantPath, "{"+p.Name+"}", url.PathEscape(samplePathValue))
				}
				if req.url.EscapedPath() != wantPath {
					t.Errorf("path %s, want %s", req.url.EscapedPath(), wantPath)
				}
				query := req.url.Query()
				for nameQ, want := range expectedQuery {
					if query.Get(nameQ) != want {
						t.Errorf("query %s = %q, want %q (raw query %s)", nameQ, query.Get(nameQ), want, req.url.RawQuery)
					}
				}
				if op.body {
					if !strings.HasPrefix(req.header.Get("Content-Type"), "application/json") {
						t.Errorf("Content-Type %q", req.header.Get("Content-Type"))
					}
					var decoded map[string]any
					if err := json.Unmarshal(req.body, &decoded); err != nil {
						t.Errorf("body is not a JSON object: %s", req.body)
					}
				}
				if req.header.Get("Authorization") != "Bearer route-key" {
					t.Errorf("Authorization %q", req.header.Get("Authorization"))
				}
			})
			count++
		}
	}
	if count != total || count == 0 {
		t.Errorf("%d routes checked, want %d", count, total)
	}
}

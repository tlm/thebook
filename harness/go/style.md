# Go Style

These rules apply to writing Go code.

## General


- Prefer non-nested error handling; use guard clauses or `else if` chains to
  avoid nested `if` blocks for error checks.
- When several error checks run only if a condition holds, and the
  function carries on when it does not, a guard clause cannot flatten
  them in place. Prefer extracting the checks into a function, where
  the condition becomes a guard clause. For example, move the checks on
  an optional value into a function that returns `nil` when the value
  is absent.
- Combine consecutive, mutually exclusive checks of the same error into an
  `if` / `else if` chain rather than separate `if` statements. This makes
  the alternatives explicit and prevents later checks from running after
  an earlier branch has handled the result. For example:
    ```go
    err := x()
    if err == nil {
        handleSuccess()
    } else if !errors.Is(err, SomeError) {
        return err
    }
    ```
  Keep independent checks separate when both must run.
- Never use inline error assignments in `if` statements
  (e.g. `if err := fn(); err != nil`). Assign the error to a variable on
  its own line first, then check it on the next line.
- Do not use `panic` as a failure-reporting mechanism. Return errors from
  functions whose contracts support them. At boundaries whose required
  signatures cannot return errors, use the established failure-reporting
  mechanism rather than changing the signature or silently discarding
  the failure.
- Avoid `New*` functions that return errors; use names like `Make*` or
  `Construct*` when construction can fail.
- Prefer package-private helpers unless API exposure is necessary.
- When passing a function literal as an argument, prefer assigning it to a
  descriptively named local variable immediately before the call. Keep the
  callback's behaviour readable on its own and the call focused on its
  arguments. Avoid inline function literals inside argument lists.
- Prefer passing and returning small, simple structs by value. Do not use
  pointers by default or solely to avoid copying.
- Use a pointer when the function must modify the caller's struct, shared
  identity is required, `nil` represents a meaningful absent value, or the
  type must not be copied (for example, a struct containing a used mutex).
  Pointers are also appropriate when required by an existing API or when
  copying a large struct has a demonstrated performance cost.
- Passing a struct by value copies its fields, not the data referenced by
  slice, map, or pointer fields. Do not treat a value parameter as a
  guarantee that the caller's underlying data cannot be modified.
- Do not assume pointers improve performance or values remain on the
  stack. Let escape analysis and measurements guide allocation-related
  decisions.
- Prefer value receivers for methods on small, simple structs when the
  method does not modify the receiver or its referenced data.
- Use pointer receivers when a method must modify the original struct,
  preserve shared identity, or avoid copying a type that must not be
  copied (for example, a struct containing a used mutex). They are also
  appropriate when copying a large receiver has a demonstrated
  performance cost.
- Keep receiver types consistent across a type's methods. If some methods
  require pointer receivers, prefer pointer receivers for the remaining
  methods rather than mixing receiver types.
- Do not use pointer receivers merely because the receiver is a struct.
  If none of the methods needs pointer semantics and the struct is small
  and safe to copy, use value receivers throughout.
- Omit the receiver name when a method does not use the receiver in its
  body. Do not introduce an unused receiver name or replace it with `_`.
  Retain the appropriate value or pointer receiver type.
- Prefer `typeVal.String()` when its contract provides the representation
  the operation requires. Convert a defined string-based type directly to
  `string` only when its public contract explicitly guarantees the required
  meaning of that conversion. Conversions within the type's own
  implementation of its representation methods are allowed.
  Implementing `fmt.Stringer` alone does not guarantee a stable or
  machine-readable representation. If no existing contract supplies the
  required representation, follow the
  [representation guidance](design.md#representation-contracts-and-ownership).
- When building a slice in a loop, prefer pre-allocating capacity with
  `make([]T, 0, n)` and growing with `append`, rather than pre-sizing with
  `make([]T, n)` and assigning by index. The append form makes the build
  pattern obvious, avoids stray zero values if the loop exits early, and
  removes the need for a manual index variable.

## Naming

- Do not declare identifiers that shadow Go's predeclared identifiers.
  This applies to parameters, named results, receivers, local variables,
  and package-level declarations. The predeclared identifiers are:
    - types: `any`, `bool`, `byte`, `comparable`, `complex64`,
      `complex128`, `error`, `float32`, `float64`, `int`, `int8`,
      `int16`, `int32`, `int64`, `rune`, `string`, `uint`, `uint8`,
      `uint16`, `uint32`, `uint64`, `uintptr`
    - functions: `append`, `cap`, `clear`, `close`, `complex`, `copy`,
      `delete`, `imag`, `len`, `make`, `max`, `min`, `new`, `panic`,
      `print`, `println`, `real`, `recover`
    - constants and zero value: `false`, `iota`, `nil`, `true`

  Choose a name that describes the value's role instead, for example
  `updated` or `next` rather than `new`, `length` or `n` rather than
  `len`, and `limit` rather than `max`. Struct fields and method names
  are exempt because they are always accessed through a selector. Do not
  rename existing identifiers solely to apply this rule; fix them when
  changing the surrounding code.
- Do not declare identifiers that shadow a package imported by the same
  file. This applies to parameters, named results, receivers, and local
  variables, even when the shadowed package is not used in that scope.
  For example, do not name a variable `url` in a file that imports
  `net/url`, or `path` in a file that imports `path`. Choose a name that
  describes the value's role, such as `endpoint` or `parsedURL` rather
  than `url`, and `configPath` rather than `path`. Rename the identifier
  rather than aliasing the import to avoid the collision.

## Error Inspection

- Use `errors.Is` to match sentinel errors. Use `errors.As` or
  `errors.AsType` to match and extract typed errors. This applies to
  production code and tests. Use APIs available in the project's minimum
  supported Go version.
- Do not substitute error-message comparisons, reflection-based type
  checks, or direct type assertions for these error-matching operations.
- Error text MUST NOT be used to identify or classify failures, except
  when the text is an explicit contract or when an external dependency
  provides no usable structured way to distinguish the required failure.
- Before relying on dependency error text, establish that no suitable
  sentinel, error type, or structured inspection API is available.
  Confine unavoidable text inspection to the integration boundary,
  document the dependency limitation, and test the recognised messages
  and handling of unrecognised messages.
- For errors owned by the project, expose meaningful failure distinctions
  through sentinel errors or well-defined error types rather than
  requiring callers to parse messages.

## Error Messages

- When adding operation context to an error, begin with a lowercase
  present participle ("-ing" verb) describing the operation. For example:
  `fmt.Errorf("reading credentials file: %w", err)`.
- Prefer "reading", "creating", and "checking" over "read", "create",
  and "check". Avoid redundant prefixes such as "failed to" or
  "error while".
- Preserve the underlying error with `%w` when wrapping.
- Errors describing invalid state or validation constraints may state
  the problem directly, e.g. "credentials file is empty".
- An error reports the fault the function found, not the operation it
  was performing or what it was performing it on. The caller adds those
  when it wraps the error, so each layer says only what it knows. For
  example:
    ```go
    // validatePerson reports the fault it found.
    return fmt.Errorf(
        "age %d not valid: must be between %d and %d",
        age,
        minAge,
        maxAge,
    )

    // Its caller says what it was doing, and to which person.
    return fmt.Errorf("validating person %q: %w", name, err)
    ```

## File and Declaration Layout

- For non-test Go files, order sections as: imports, types, consts, vars,
  funcs. Keep entries in each section alphabetical.
- For structs and interfaces, keep member declarations in alphabetical order.
  When members have their own comments, separate each documented member with a
  blank line. Undocumented members may remain grouped together when that
  improves readability.
- Preserve semantic ordering when alphabetical ordering would affect
  behaviour, initialisation, or a required data layout, including meaningful
  ordering within `iota` groups.
- Avoid underscores used only as word separators in Go filenames.
  Preserve underscores required by Go tooling, including platform-selection
  and `_test.go` suffixes.
  For example, use `parsereadrequest_test.go`, not
  `parse_read_request_test.go`.

## Formatting

- Prefer shallow scope and fewer indentation levels. Long functions are
  fine when the logic is simple and flat (negative-space style).
- Do not collapse function bodies onto a single line; always use the full
  brace-and-newline form for readability.
- Group related logic together without blank lines between related
  statements. Use blank lines only to separate distinct blocks of logic.
- Guard clauses that check different things are distinct blocks of
  logic: separate them with a blank line. This includes different
  properties of one value, such as its type, its content, and its
  membership of a set. Keep guard clauses together when they make the
  same check under different conditions, such as a lower and an upper
  bound.
- Do not use section divider comments (e.g. `// -----`).
- Keep Go source lines within 80 characters. Allow exceptions for content
  that cannot reasonably be split, such as struct tags, tool directives,
  import paths, URLs, or indivisible literals. Do not change semantics
  solely to satisfy the line-length limit. The line-length and multi-line
  argument rules below apply to both function definitions and call sites.
- When a function call or signature does not fit on one line, place each
  argument or parameter on its own indented line. Start the closing
  parenthesis on a new line.
- If the return types still exceed 80 characters when on one line, break
  them onto individual lines between their own parentheses.
- When a function has more than three return values, return a struct
  (alongside the error) rather than a long return tuple.

### Formatting Examples

The examples progress from compact forms to nested calls and function-type
conversions. They are fragments; imports and surrounding declarations are
omitted.

#### Compact Functions and Calls

Keep short signatures and calls compact; wrapping is not required merely
because a function has parameters.

```go
func normaliseName(name string) string {
    return strings.TrimSpace(name)
}
```

```go
name := normaliseName(input)
```

#### Wrapped Calls

When a call exceeds 80 characters, place each argument on its own line.

```go
qualifiedName := qualifiedResourceName(
    resourceNamespace,
    resourceKind,
    resourceName,
)
```

#### Wrapped Function Definitions

When an ordinary function definition's signature exceeds 80 characters,
place each parameter on its own line. Keep the return types on the closing
parenthesis line when they fit.

```go
func qualifiedResourceName(
    resourceNamespace string,
    resourceKind string,
    resourceName string,
) string {
    return resourceNamespace + "/" + resourceKind + "/" + resourceName
}
```

#### Wrapped Return Values

If the return types still exceed 80 characters after wrapping the
parameters, wrap the return list too. Here, `ResourceConfiguration` and
`ResourceValidationReport` represent application types.

```go
func buildResourceIndexes(
    resources []ResourceConfiguration,
) (
    map[string]ResourceConfiguration,
    map[string]ResourceValidationReport,
    error,
) {
    // Implementation omitted.
}
```

#### Nested Calls

Consider each call independently. The outer call needs wrapping, but the
inner call remains compact because it fits.

```go
return fmt.Errorf(
    "validating resource %q in namespace %q: %w",
    strings.TrimSpace(resourceName),
    namespace,
    err,
)
```

#### Function Literals as Arguments

Define the callback separately so its behaviour is easy to read, then pass
it to the call. `http.HandleFunc` registers it as a request handler.

```go
handleHealth := func(w http.ResponseWriter, r *http.Request) {
    w.WriteHeader(http.StatusNoContent)
}
http.HandleFunc("/health", handleHealth)
```

#### Wrapped Function-Literal Signatures

Apply the parameter-layout rule to anonymous functions too. Here,
`processRequest` represents existing application logic; `handleRequest`
is a function value that delegates to it. Apply the signature layout to
that separately declared callback, then pass its variable to the caller.

```go
handleRequest := func(
    requestContext context.Context,
    resourceName string,
    resourceVersion string,
) error {
    return processRequest(requestContext, resourceName, resourceVersion)
}
```

#### Named Function-Type Conversions

Unlike `http.HandleFunc`, `http.HandlerFunc` is a named function type.
This expression converts a function value into that type, which implements
`http.Handler`. It does not register or execute the handler. Define the
function value separately before converting it.

```go
handleHealth := func(w http.ResponseWriter, r *http.Request) {
    w.WriteHeader(http.StatusNoContent)
}
handler := http.HandlerFunc(handleHealth)
```


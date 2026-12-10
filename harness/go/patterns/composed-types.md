# Composed Types

Use this pattern when designing or changing a type whose fields have
rules between them: fields that are meaningful only together, or groups
of fields that exclude one another.

## Principle

Shape the data the way its rules are shaped. When some fields of a type
are meaningful only together, give that group its own type and build
the whole from the parts. Each part checks its own rules. The whole
states only how its parts relate, such as which one was given.

A flat type with every field optional records what can be stored, not
which combinations make sense. Its rules become conditions across
fields, which grow faster than the fields do and cannot be tested
apart. A part names the concept it holds, keeps its rules with its
data, and can be tested and reused alone. A new field changes one part,
and a new alternative is a new part.

## Embedding or a Named Field

For each part, ask whether its fields and methods belong to the whole,
or whether the part is something callers refer to by name.

- Embed the part when its members are the whole's own vocabulary.
  Callers write `listener.Host`, and can still ask the part about itself
  through `listener.TCPEndpoint`.
- Use a named field when the part is a distinct thing in the domain
  that callers handle as a unit, pass to other code, or could have more
  than one of.

Embedding means "is built from", not "is a kind of". It is not
inheritance: a part's methods see only the part.

Weigh the consequences of the choice:

- Embedding promotes every exported field and method of the part onto
  the whole. This widens an exported type, and the whole can satisfy an
  interface by accident.
- When two embedded parts have a member with the same name, neither is
  promoted. Callers reach it through the part, as in
  `listener.TCPEndpoint.Given()`.
- The external representation follows the choice. `encoding/json`
  flattens embedded structs, `gopkg.in/yaml` does so only with the
  `yaml:",inline"` tag, and named fields nest. Check the encoders the
  type is used with.
- Code that walks a struct by reflection must follow embedded fields.

Keep to one level of parts in most cases.

## Alternatives

Go has no type meaning "exactly one of these shapes". Approximate it by
giving each alternative part a method that reports whether it was
given, and let the whole check that exactly one was. The whole's rule
is then about its parts, not about every pair of fields.

## Example

A listener accepts connections on a TCP address or a Unix socket, not
both. Its host and port are given together. The endpoints are embedded
because their fields are the listener's own settings.

```go
package listener

import (
    "errors"
    "fmt"
)

// Listener describes where a server accepts connections. Exactly one
// of its endpoints is given.
type Listener struct {
    Name string
    TCPEndpoint
    UnixEndpoint
}

// TCPEndpoint is a network address. Its host and port are given
// together.
type TCPEndpoint struct {
    Host string
    Port int
}

// Given reports whether any field of the endpoint was set.
func (e TCPEndpoint) Given() bool {
    return e.Host != "" || e.Port != 0
}

// Validate checks that the endpoint has both a host and a port.
func (e TCPEndpoint) Validate() error {
    if e.Host == "" || e.Port == 0 {
        return errors.New("host and port must be given together")
    }
    return nil
}

// UnixEndpoint is the path of a Unix domain socket.
type UnixEndpoint struct {
    Path string
}

// Given reports whether the socket path was set.
func (e UnixEndpoint) Given() bool {
    return e.Path != ""
}

// Validate checks that exactly one endpoint is given and that it is
// complete.
func (l Listener) Validate() error {
    tcp, socket := l.TCPEndpoint.Given(), l.UnixEndpoint.Given()
    switch {
    case tcp && socket:
        return errors.New("only one of a TCP and a Unix endpoint may be given")
    case tcp:
        if err := l.TCPEndpoint.Validate(); err != nil {
            return fmt.Errorf("validating TCP endpoint: %w", err)
        }
        return nil
    case socket:
        return nil
    default:
        return errors.New("an endpoint must be given")
    }
}
```

Both endpoints define `Given`, so `listener.Given()` is ambiguous and
the listener calls each through its part. The listener's own `Validate`
takes precedence over the promoted `TCPEndpoint.Validate`.

# Resolve overlapping types across a polymorphic call

`test` and checked functions defined with `create` should accept a value exactly when it and all previously accepted observations admit a common assignment of environment types under the signature's type-class constraints. Each constructor variable uses one environment entry throughout, with a common type for each leading parameter it leaves unapplied. The evidence spans curried arguments, returns and calls to checked callbacks, including callbacks invoked after the enclosing call returns. Each reuse of a partial application extends its prior evidence independently, and the implementation and callbacks run once per invocation that passes its input checks.

In the default environment, a checked `f String -> f String` call with input `[1, 'x']` and output `[2, 'y']` should pass via `Array2`. The same input with output `[true, 'y']` should raise a type error.

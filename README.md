# tension

Use this package when a value is a tension along a surface, such as a membrane's: force per length of edge. `Tension` is a namespace; start from `Tension.Surface`, a kind of quantity of swift-quantity, and make an amount with `Tension.Surface.amount(_:)`; it is a `Tension.Surface.Value<Scalar>`, a `Tagged<Tension.Surface, Scalar>`. A string's tension is a `Force` (swift-force), not a kind here.

## Laws

- An amount of surface tension is stored in newtons per metre, the coherent SI unit, and is laid out exactly as its scalar.
- Its dimension is mass: 1, time: -2 (exponents of the base dimensions), a force per length.
- Amounts of surface tension add, scale and compare as swift-quantity gives every kind; they never mix with another kind, even one of the same dimension: a surface tension is never a `Stiffness`.
- It has no operator of its own: a force over a length is a stiffness (swift-stiffness), so a surface tension is made with `amount`.

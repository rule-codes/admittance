# admittance

Use this package when a value is one of the kinds of admittance. `Admittance` is a namespace; each kind nested in it is a kind of quantity of swift-quantity, and an amount of it is a `Tagged<Admittance.Kind, Scalar>`.

## Laws

- `Admittance.Mechanical` is mechanical admittance: velocity per force, stored in metres per newton second, of dimension mass: -1, time: 1; make an amount with `Admittance.Mechanical.amount(_:)`.
- Amounts of one kind add, scale and compare as swift-quantity gives every kind; they never mix with another kind, even one of the same dimension.
- A velocity over a force is a mechanical admittance, and a mechanical admittance times a force is a velocity.
- A mechanical admittance is the reciprocal of a mechanical impedance: `impedance.admittance` and `admittance.impedance`.

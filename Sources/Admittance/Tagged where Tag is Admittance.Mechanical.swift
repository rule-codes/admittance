public import Quantity

extension Tagged::Tagged where Tag == Admittance.Mechanical, Underlying: Numeric {
    /// The velocity this admittance gives under the force `rhs`.
    @inlinable
    public static func * (lhs: Self, rhs: Force.Value<Underlying>) -> Velocity.Value<Underlying> {
        Velocity.amount(lhs.underlying * rhs.underlying)
    }
}

extension Tagged::Tagged where Tag == Admittance.Mechanical, Underlying: FloatingPoint {
    /// The mechanical impedance this admittance is the reciprocal of.
    @inlinable
    public var impedance: Impedance.Mechanical.Value<Underlying> {
        Impedance.Mechanical.amount(1 / underlying)
    }
}

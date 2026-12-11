public import Quantity

extension Tagged::Tagged where Tag == Admittance.Mechanical, Underlying: Numeric {
    @inlinable
    public static func * (lhs: Self, rhs: Force.Value<Underlying>) -> Velocity.Value<Underlying> {
        Velocity.amount(lhs.underlying * rhs.underlying)
    }
}

extension Tagged::Tagged where Tag == Admittance.Mechanical, Underlying: FloatingPoint {
    @inlinable
    public var impedance: Impedance.Mechanical.Value<Underlying> {
        Impedance.Mechanical.amount(1 / underlying)
    }
}

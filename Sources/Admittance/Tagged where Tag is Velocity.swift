public import Quantity

extension Tagged::Tagged where Tag == Velocity, Underlying: FloatingPoint {
    /// The mechanical admittance that moves at this velocity under `rhs`.
    @inlinable
    public static func / (lhs: Self, rhs: Force.Value<Underlying>) -> Admittance.Mechanical.Value<Underlying> {
        Admittance.Mechanical.amount(lhs.underlying / rhs.underlying)
    }
}

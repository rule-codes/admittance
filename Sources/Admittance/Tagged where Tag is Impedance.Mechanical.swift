public import Quantity

extension Tagged::Tagged where Tag == Impedance.Mechanical, Underlying: FloatingPoint {
    /// The mechanical admittance this impedance is the reciprocal of.
    @inlinable
    public var admittance: Admittance.Mechanical.Value<Underlying> {
        Admittance.Mechanical.amount(1 / underlying)
    }
}

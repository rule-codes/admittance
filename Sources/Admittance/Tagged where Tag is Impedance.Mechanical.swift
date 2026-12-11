public import Quantity

extension Tagged::Tagged where Tag == Impedance.Mechanical, Underlying: FloatingPoint {
    @inlinable
    public var admittance: Admittance.Mechanical.Value<Underlying> {
        Admittance.Mechanical.amount(1 / underlying)
    }
}

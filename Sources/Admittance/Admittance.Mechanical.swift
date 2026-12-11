extension Admittance {
    public enum Mechanical {}
}

extension Admittance.Mechanical: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(mass: -1, time: 1) }
}

extension Admittance.Mechanical {
    public typealias Value<Scalar> = Tagged<Admittance.Mechanical, Scalar>
}

extension Admittance {
    /// Mechanical admittance: velocity per force, stored in metres per newton second.
    public enum Mechanical {}
}

extension Admittance.Mechanical: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(mass: -1, time: 1) }
}

extension Admittance.Mechanical {
    /// An amount of this kind, its scalar in metres per newton second.
    public typealias Value<Scalar> = Tagged<Admittance.Mechanical, Scalar>
}

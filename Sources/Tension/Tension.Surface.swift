extension Tension {
    /// Surface tension: the pull along a surface, such as a membrane's, per length of the edge it pulls across,
    /// stored in newtons per metre.
    public enum Surface {}
}

extension Tension.Surface: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(mass: 1, time: -2) }
}

extension Tension.Surface {
    /// An amount of this kind, its scalar in newtons per metre.
    public typealias Value<Scalar> = Tagged<Tension.Surface, Scalar>
}

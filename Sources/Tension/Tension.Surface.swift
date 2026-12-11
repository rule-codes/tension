extension Tension {
    @frozen public enum Surface {}
}

extension Tension.Surface: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(mass: 1, time: -2) }
}

extension Tension.Surface {
    public typealias Value<Scalar> = Tagged<Tension.Surface, Scalar>
}

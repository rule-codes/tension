import Force
import Space
import Stiffness
import Tension
import Testing

enum `Tension Tests` {}

extension `Tension Tests` {
    @Suite struct `Surface tension is a kind of quantity in newtons per metre` {
        @Test func `Its dimension is mass: 1, time: -2`() {
            #expect(Tension.Surface.dimension == Quantity.Dimension(mass: 1, time: -2))
        }

        @Test func `Its dimension is a force per length of edge`() {
            #expect(Tension.Surface.dimension == Force.dimension / Space::Space.Measure<1, Space.Physical>.dimension)
        }

        @Test func `An amount given in newtons per metre keeps its scalar`() {
            #expect(Tension.Surface.amount(2.5).underlying == 2.5)
        }

        @Test func `Amounts add and scale as their scalars do`() {
            #expect(Tension.Surface.amount(1.5) + Tension.Surface.amount(2.5) == Tension.Surface.amount(4.0))
            #expect(Tension.Surface.amount(1.5) * 2.0 == Tension.Surface.amount(3.0))
        }

        @Test func `An amount is laid out exactly as its scalar`() {
            #expect(MemoryLayout<Tension.Surface.Value<Double>>.size == MemoryLayout<Double>.size)
            #expect(MemoryLayout<Tension.Surface.Value<Double>>.alignment == MemoryLayout<Double>.alignment)
            #expect(MemoryLayout<Tension.Surface.Value<Double>>.stride == MemoryLayout<Double>.stride)
        }

        @Test func `Amounts compare as their scalars do`() {
            #expect(Tension.Surface.amount(1.5) < Tension.Surface.amount(2.5))
            #expect(Tension.Surface.amount(2.5) == Tension.Surface.amount(2.5))
        }

        @Test func `A surface tension is never a stiffness, though their dimensions are equal`() {
            #expect(Tension.Surface.dimension == Stiffness.dimension)
            #expect(ObjectIdentifier(Tension.Surface.Value<Double>.self) != ObjectIdentifier(Stiffness.Value<Double>.self))
        }

        @Test func `A force over a length is a stiffness, so a surface tension is made with amount`() {
            let quotient = Force.newtons(3.0) / Space::Space.Measure<1, Space.Physical>.amount(2.0)
            #expect(ObjectIdentifier(type(of: quotient)) == ObjectIdentifier(Stiffness.Value<Double>.self))
            #expect(Tension.Surface.amount(quotient.underlying).underlying == 1.5)
        }
    }
}

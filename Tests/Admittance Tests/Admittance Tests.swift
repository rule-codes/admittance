import Admittance
import Testing

enum `Admittance Tests` {}

extension `Admittance Tests` {
    @Suite struct `Admittance holds kinds of quantity` {
        @Test func `Mechanical is in metres per newton second, of dimension mass: -1, time: 1`() {
            #expect(Admittance.Mechanical.dimension == Quantity.Dimension(mass: -1, time: 1))
            #expect(Admittance.Mechanical.amount(2.5).underlying == 2.5)
        }
    }

    @Suite struct `A mechanical admittance is a velocity over a force` {
        @Test func `Its dimension balances`() {
            #expect(Admittance.Mechanical.dimension == Velocity.dimension / Force.dimension)
        }

        @Test func `A mechanical admittance is the reciprocal of a mechanical impedance`() {
            #expect(Impedance.Mechanical.amount(4.0).admittance == Admittance.Mechanical.amount(0.25))
            #expect(Admittance.Mechanical.amount(0.25).impedance == Impedance.Mechanical.amount(4.0))
        }

        @Test func `A velocity over a force, and back`() {
            let admittance = Velocity.amount(6.0) / Force.newtons(2.0)
            #expect(admittance == Admittance.Mechanical.amount(3.0))
            #expect(admittance * Force.newtons(2.0) == Velocity.amount(6.0))
        }
    }
}

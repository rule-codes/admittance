#if (os(macOS) || os(Linux)) && !DEBUG
    import Admittance
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Tagged multiplies a mechanical admittance by a force`() {
            let admittance = Admittance.Mechanical.amount(3.0)
            let force = Force.newtons(2.0)
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) { Benchmark.consume(admittance * force) }
        }

        @Test
        func `Tagged divides a velocity by a force`() {
            let velocity = Velocity.amount(6.0)
            let force = Force.newtons(2.0)
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) { Benchmark.consume(velocity / force) }
        }

        @Test
        func `Tagged gives the admittance of a mechanical impedance`() {
            let impedance = Impedance.Mechanical.amount(4.0)
            Self.record("Tagged::Tagged.admittance", expected: 0) { Benchmark.consume(impedance.admittance) }
        }

        @Test
        func `Tagged gives the impedance of a mechanical admittance`() {
            let admittance = Admittance.Mechanical.amount(0.25)
            Self.record("Tagged::Tagged.impedance", expected: 0) { Benchmark.consume(admittance.impedance) }
        }
    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO
    import ISO_3166_1
    import Testing

    extension Allocations {
        @Test
        func `ISO 3166-1 Alpha2 init from a string makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Alpha2.init(_: some StringProtocol)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`1`.Alpha2("nl")) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Alpha2 encode makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Alpha2.encode(to:)", expected: 0) {
                do { Benchmark.consume(try (ISO.`3166`.`1`.Alpha2.nl).encode(to: Allocations.Encoder())) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Alpha2 decode makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Alpha2.init(from:)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`1`.Alpha2(from: Allocations.Decoder(text: "nl"))) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Alpha3 init from a string makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Alpha3.init(_: some StringProtocol)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`1`.Alpha3("nld")) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Alpha3 encode makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Alpha3.encode(to:)", expected: 0) {
                do { Benchmark.consume(try (ISO.`3166`.`1`.Alpha3.nld).encode(to: Allocations.Encoder())) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Alpha3 decode makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Alpha3.init(from:)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`1`.Alpha3(from: Allocations.Decoder(text: "nld"))) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Code init from a string makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Code.init(_:)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`1`.Code("nl")) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Code encode makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Code.encode(to:)", expected: 0) {
                do { Benchmark.consume(try (ISO.`3166`.`1`.Code.alpha2(.nl)).encode(to: Allocations.Encoder())) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Code decode makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Code.init(from:)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`1`.Code(from: Allocations.Decoder(text: "nl"))) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Exceptional init from a string makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Exceptional.init(_:)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`1`.Exceptional("eu")) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Exceptional encode makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Exceptional.encode(to:)", expected: 0) {
                do { Benchmark.consume(try (ISO.`3166`.`1`.Exceptional.eu).encode(to: Allocations.Encoder())) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Exceptional decode makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Exceptional.init(from:)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`1`.Exceptional(from: Allocations.Decoder(text: "eu"))) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Numeric init from a string makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Numeric.init(_: some StringProtocol)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`1`.Numeric("528")) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Numeric encode makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Numeric.encode(to:)", expected: 0) {
                do { Benchmark.consume(try (ISO.`3166`.`1`.Numeric.`528`).encode(to: Allocations.Encoder())) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Numeric decode makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Numeric.init(from:)", expected: 0) {
                do { Benchmark.consume(try ISO.`3166`.`1`.Numeric(from: Allocations.Decoder(text: "528"))) } catch {}
            }
        }

        @Test
        func `ISO 3166-1 Alpha2 init from an Alpha3 makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Alpha2.init(_: ISO.`3166`.`1`.Alpha3)", expected: 0) {
                Benchmark.consume(ISO.`3166`.`1`.Alpha2(ISO.`3166`.`1`.Alpha3.nld))
            }
        }

        @Test
        func `ISO 3166-1 Alpha2 init from a Numeric makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Alpha2.init(_: ISO.`3166`.`1`.Numeric)", expected: 0) {
                Benchmark.consume(ISO.`3166`.`1`.Alpha2(ISO.`3166`.`1`.Numeric.`528`))
            }
        }

        @Test
        func `ISO 3166-1 Alpha3 init from an Alpha2 makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Alpha3.init(_: ISO.`3166`.`1`.Alpha2)", expected: 0) {
                Benchmark.consume(ISO.`3166`.`1`.Alpha3(ISO.`3166`.`1`.Alpha2.nl))
            }
        }

        @Test
        func `ISO 3166-1 Numeric init from an Alpha2 makes no allocation`() {
            Self.record("ISO.`3166`.`1`.Numeric.init(_: ISO.`3166`.`1`.Alpha2)", expected: 0) {
                Benchmark.consume(ISO.`3166`.`1`.Numeric(ISO.`3166`.`1`.Alpha2.nl))
            }
        }
    }
#endif

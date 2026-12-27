import Foundation
import Testing

@testable import ISO_3166_1

enum `Exceptional Tests` {}

extension `Exceptional Tests` {
    @Suite
    struct Exceptional {
        @Test
        func `the thirteen exceptionally reserved codes are read`() throws {
            for code in ["ac", "cp", "cq", "dg", "ea", "eu", "ez", "fx", "ic", "su", "ta", "uk", "un"] {
                #expect(try ISO.`3166`.`1`.Exceptional(code.uppercased()).value == code)
            }
            #expect(ISO.`3166`.`1`.Exceptional.allCases.count == 13)
        }

        @Test
        func `an assigned country code is not exceptional`() {
            #expect(throws: ISO.`3166`.`1`.Exceptional.Error.invalidExceptionalCode("nl")) {
                try ISO.`3166`.`1`.Exceptional("nl")
            }
        }

        @Test
        func `a code of the wrong shape is refused for its shape`() {
            #expect(throws: ISO.`3166`.`1`.Exceptional.Error.invalidCodeLength(3)) {
                try ISO.`3166`.`1`.Exceptional("eur")
            }
            #expect(throws: ISO.`3166`.`1`.Exceptional.Error.invalidCharacters("u1")) {
                try ISO.`3166`.`1`.Exceptional("u1")
            }
        }

        @Test
        func `an exceptional code encodes as one string and decoding checks it`() throws {
            let data = try JSONEncoder().encode(try ISO.`3166`.`1`.Exceptional("UK"))
            #expect(String(decoding: data, as: UTF8.self) == "\"uk\"")
            #expect(try JSONDecoder().decode(ISO.`3166`.`1`.Exceptional.self, from: data).description == "uk")
            #expect(throws: (any Swift.Error).self) {
                try JSONDecoder().decode(ISO.`3166`.`1`.Exceptional.self, from: Data("\"nl\"".utf8))
            }
        }
    }
}

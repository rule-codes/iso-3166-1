import ASCII
import Standard_Library_Extensions

extension ISO.`3166`.`1` {

    public struct Alpha3: Sendable, Equatable, Hashable {

        public let value: String

        public init(_ value: some StringProtocol) throws(Error) {
            self.value = try Self.validCodes.member(
                value,
                cased: { $0.lowercased() },
                where: { $0.ascii.isLetter },
                else: Error.init
            )
        }
    }
}

extension ISO.`3166`.`1`.Alpha3 {

    internal init(unchecked value: String) {
        self.value = value
    }

    internal static let validCodes: Set<String> = {
        Set(allCases.map { $0.value })
    }()
}

extension ISO.`3166`.`1`.Alpha3: CustomStringConvertible {
    public var description: String { value }
}

#if !hasFeature(Embedded)
    extension ISO.`3166`.`1`.Alpha3: Codable {

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(value)
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            let string = try container.decode(String.self)
            try self.init(string)
        }
    }
#endif

extension ISO.`3166`.`1`.Alpha3 {

    public init(_ alpha2: ISO.`3166`.`1`.Alpha2) {

        guard let alpha3 = ISO.`3166`.`1`.alpha2ToAlpha3[alpha2] else {
            preconditionFailure()
        }
        self = alpha3
    }
}

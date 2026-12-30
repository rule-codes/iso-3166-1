import ASCII
import Standard_Library_Extensions

extension ISO.`3166`.`1` {

    public struct Numeric: Sendable {

        internal let country: Country

        internal init(country: Country) {
            self.country = country
        }

        public init(_ value: some StringProtocol) throws(Error) {
            guard
                let key = Key(value),
                let country = Country(numeric: key)
            else { throw Error(Set<String>.Refusal(of: String(value), count: 3, where: { $0.ascii.isDigit })) }
            self.init(country: country)
        }
    }
}

extension ISO.`3166`.`1`.Numeric {
    public var value: String { country.numeric }
}

extension ISO.`3166`.`1`.Numeric: Hashable {

    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.country == rhs.country
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(country)
    }
}

extension ISO.`3166`.`1`.Numeric: CustomStringConvertible {
    public var description: String { value }
}

#if !hasFeature(Embedded)
    extension ISO.`3166`.`1`.Numeric: Codable {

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

extension ISO.`3166`.`1`.Numeric {

    public init(_ alpha2: ISO.`3166`.`1`.Alpha2) {
        self.init(country: alpha2.country)
    }
}

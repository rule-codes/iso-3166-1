import Standard_Library_Extensions

extension ISO.`3166`.`1` {

    public struct Alpha2: Sendable {

        internal let country: Country

        internal init(country: Country) {
            self.country = country
        }

        public init(_ value: some StringProtocol) throws(Error) {
            guard
                let key = Key(value),
                let country = Country(alpha2: key)
            else { throw Error(Set<String>.Refusal(letters: value, count: 2)) }
            self.init(country: country)
        }
    }
}

extension ISO.`3166`.`1`.Alpha2 {
    public var value: String { country.alpha2 }
}

extension ISO.`3166`.`1`.Alpha2: Hashable {

    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.country == rhs.country
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(country)
    }
}

extension ISO.`3166`.`1`.Alpha2: CustomStringConvertible {
    public var description: String { value }
}

#if !hasFeature(Embedded)
    extension ISO.`3166`.`1`.Alpha2: Codable {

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

extension ISO.`3166`.`1`.Alpha2 {

    public init(_ alpha3: ISO.`3166`.`1`.Alpha3) {
        self.init(country: alpha3.country)
    }

    public init(_ numeric: ISO.`3166`.`1`.Numeric) {
        self.init(country: numeric.country)
    }
}

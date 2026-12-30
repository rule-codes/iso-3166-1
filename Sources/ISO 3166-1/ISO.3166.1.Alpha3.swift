import Standard_Library_Extensions

extension ISO.`3166`.`1` {

    public struct Alpha3: Sendable {

        internal let country: Country

        internal init(country: Country) {
            self.country = country
        }

        public init(_ value: some StringProtocol) throws(Error) {
            guard
                let key = Key(value),
                let country = Country(alpha3: key)
            else { throw Error(Set<String>.Refusal(letters: value, count: 3)) }
            self.init(country: country)
        }
    }
}

extension ISO.`3166`.`1`.Alpha3 {
    public var value: String { country.alpha3 }
}

extension ISO.`3166`.`1`.Alpha3: Hashable {

    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.country == rhs.country
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(country)
    }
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
        self.init(country: alpha2.country)
    }
}

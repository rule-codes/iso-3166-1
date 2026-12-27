extension ISO.`3166`.`1` {

    public enum Code: Sendable, Equatable, Hashable {

        case alpha2(Alpha2)

        case alpha3(Alpha3)

        case numeric(Numeric)
    }
}

extension ISO.`3166`.`1`.Code: CustomStringConvertible {
    public var description: String {
        switch self {
        case .alpha2(let code):
            return code.value

        case .alpha3(let code):
            return code.value

        case .numeric(let code):
            return code.value
        }
    }
}

extension ISO.`3166`.`1`.Code {

    public init(_ code: some StringProtocol) throws(ISO.`3166`.`1`.Error) {
        guard let key = ISO.`3166`.`1`.Key(code) else {
            throw ISO.`3166`.`1`.Error(refusing: code)
        }

        self =
            if let country = ISO.`3166`.`1`.Country(alpha2: key) {
                .alpha2(ISO.`3166`.`1`.Alpha2(country: country))
            } else if let country = ISO.`3166`.`1`.Country(alpha3: key) {
                .alpha3(ISO.`3166`.`1`.Alpha3(country: country))
            } else if let country = ISO.`3166`.`1`.Country(numeric: key) {
                .numeric(ISO.`3166`.`1`.Numeric(country: country))
            } else {
                throw ISO.`3166`.`1`.Error(refusing: code)
            }
    }
}

#if !hasFeature(Embedded)
    extension ISO.`3166`.`1`.Code: Codable {

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(description)
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            let string = try container.decode(String.self)
            try self.init(string)
        }
    }
#endif

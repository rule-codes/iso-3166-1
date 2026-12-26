import Standard_Library_Extensions

extension ISO.`3166`.`1`.Numeric {

    public enum Error: Swift::Error, Sendable, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidNumericCode(String)
    }
}

extension ISO.`3166`.`1`.Numeric.Error: Swift.Hashable {}

extension ISO.`3166`.`1`.Numeric.Error {

    init(_ refusal: Set<String>.Refusal) {
        self = refusal.fold(
            count: Self.invalidCodeLength,
            characters: Self.invalidCharacters,
            absent: Self.invalidNumericCode
        )
    }
}

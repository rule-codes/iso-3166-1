import Standard_Library_Extensions

extension ISO.`3166`.`1`.Exceptional {

    public enum Error: Swift::Error, Sendable, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidExceptionalCode(String)
    }
}

extension ISO.`3166`.`1`.Exceptional.Error: Swift.Hashable {}

extension ISO.`3166`.`1`.Exceptional.Error {

    init(_ refusal: Set<String>.Refusal) {
        self = refusal.fold(
            count: Self.invalidCodeLength,
            characters: Self.invalidCharacters,
            absent: Self.invalidExceptionalCode
        )
    }
}

import ASCII
import Standard_Library_Extensions

extension ISO.`3166`.`1` {

    public enum Error: Swift::Error, Sendable, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidAlpha2Code(String)

        case invalidAlpha3Code(String)

        case invalidNumericCode(String)
    }
}

extension ISO.`3166`.`1`.Error: Swift.Hashable {}

extension ISO.`3166`.`1`.Error {

    internal init(refusing text: some StringProtocol) {
        self =
            switch text.count {
            case _ where !text.allSatisfy({ $0.isASCII }):
                .invalidCharacters(String(text))

            case 2 where text.allSatisfy({ $0.ascii.isLetter }):
                .invalidAlpha2Code(text.lowercased())

            case 3 where text.allSatisfy({ $0.ascii.isLetter }):
                .invalidAlpha3Code(text.lowercased())

            case 3 where text.allSatisfy({ $0.ascii.isDigit }):
                .invalidNumericCode(String(text))

            case 2, 3:
                .invalidCharacters(text.lowercased())

            default:
                .invalidCodeLength(text.count)
            }
    }
}

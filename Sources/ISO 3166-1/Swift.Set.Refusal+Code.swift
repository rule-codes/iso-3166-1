import ASCII
import Standard_Library_Extensions

extension Swift.Set<Swift.String>.Refusal {

    internal init(of text: String, count: Int, where isAllowed: (Character) -> Bool) {
        self =
            if text.count != count {
                .count(text.count)
            } else if text.allSatisfy(isAllowed) {
                .absent(text)
            } else {
                .characters(text)
            }
    }

    internal init(letters text: some StringProtocol, count: Int) {
        self =
            if text.allSatisfy({ $0.isASCII }) {
                Self(of: text.lowercased(), count: count, where: { $0.ascii.isLetter })
            } else {
                .characters(String(text))
            }
    }
}

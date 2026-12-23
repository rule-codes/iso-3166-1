import ISO_3166_1
import Testing

@Suite
struct `ISO.3166.1.Alpha2 Tests` {
    @Test
    func `a part 1 code parses at its part's path`() throws {
        #expect(try ISO.`3166`.`1`.Alpha2("NL") == .nl)
    }
}

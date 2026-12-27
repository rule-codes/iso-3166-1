extension ISO.`3166`.`1` {

    internal struct Key {

        internal let bits: UInt32

        internal init?(_ text: some StringProtocol) {
            var bits: UInt32 = 1
            for byte in String(text).utf8 {
                guard bits >> 24 == 0 else { return nil }
                bits = bits << 8 | UInt32(byte)
            }
            self.bits = bits
        }
    }
}

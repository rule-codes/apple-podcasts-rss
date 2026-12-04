package import Cardinal

extension Swift::UInt {
    /// The count `cardinal` holds, exactly; until https://github.com/rule-codes/cardinal/issues/2 gives this
    /// conversion in Cardinal itself.
    package init(_ cardinal: Cardinal) {
        self.init(bitPattern: Swift::Int(bitPattern: cardinal))
    }
}

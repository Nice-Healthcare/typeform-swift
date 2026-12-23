@available(*, deprecated, message: "Prefer `Form.validate(responses:)`")
public extension Responses {
    /// Verify that `ResponseValue`s in the collection are valid given the `Field` definitions.
    ///
    /// For instance: if a `MultipleChoice` field which only allows a single-selection has more than one `Choice`,
    /// this is an invalid state.
    ///
    /// - parameters:
    ///   - fields: The `Form.fields` used to validate the collection.
    func validResponseValues(given fields: [Field]) -> Bool {
        invalidResponseValues(given: fields).isEmpty
    }

    /// Collection of invalid `Reference` keys based on expected `ResponseValue` types.
    ///
    /// For instance: if a `MultipleChoice` field which only allows a single-selection has more than one `Choice`,
    /// this is an invalid state.
    ///
    /// - parameters:
    ///   - fields: The `Form.fields` used to validate the collection.
    func invalidResponseValues(given fields: [Field]) -> [Reference] {
        compactMap { key, value -> Reference? in
            guard let field = fields.field(withRef: key) else {
                return key
            }

            do {
                try field.validate(response: value)
                return nil
            } catch {
                return key
            }
        }
    }
}

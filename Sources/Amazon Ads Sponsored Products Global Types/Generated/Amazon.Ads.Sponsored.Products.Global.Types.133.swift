public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMonetaryBudget: Hashable, Sendable, JSON.Coded {
        public var value: Double

        public init(value: Double) {
            self.value = value
        }
    }
}

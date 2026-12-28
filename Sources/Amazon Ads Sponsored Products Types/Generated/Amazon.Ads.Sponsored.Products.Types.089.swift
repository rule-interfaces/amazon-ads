import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMonetaryBudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudget")
        public var monetaryBudget: Amazon.Ads.Sponsored.Products.CreateMonetaryBudget

        public init(monetaryBudget: Amazon.Ads.Sponsored.Products.CreateMonetaryBudget) {
            self.monetaryBudget = monetaryBudget
        }
    }
}

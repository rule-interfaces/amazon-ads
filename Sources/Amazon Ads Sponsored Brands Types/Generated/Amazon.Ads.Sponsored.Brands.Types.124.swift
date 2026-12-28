import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMonetaryBudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudget")
        public var monetaryBudget: Amazon.Ads.Sponsored.Brands.CreateMonetaryBudget

        public init(monetaryBudget: Amazon.Ads.Sponsored.Brands.CreateMonetaryBudget) {
            self.monetaryBudget = monetaryBudget
        }
    }
}

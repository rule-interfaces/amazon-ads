import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetaryBudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudget")
        public var monetaryBudget: Amazon.Ads.Sponsored.Brands.MonetaryBudget

        public init(monetaryBudget: Amazon.Ads.Sponsored.Brands.MonetaryBudget) {
            self.monetaryBudget = monetaryBudget
        }
    }
}

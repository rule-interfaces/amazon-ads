import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignOptimizations: Hashable, Sendable, JSON.Coded {
        @Named("bidSettings")
        public var bidSettings: Amazon.Ads.Sponsored.Products.BidSettings?
        @Named("budgetSettings")
        public var budgetSettings: Amazon.Ads.Sponsored.Products.BudgetSettings?

        public init(bidSettings: Amazon.Ads.Sponsored.Products.BidSettings? = nil, budgetSettings: Amazon.Ads.Sponsored.Products.BudgetSettings? = nil) {
            self.bidSettings = bidSettings
            self.budgetSettings = budgetSettings
        }
    }
}

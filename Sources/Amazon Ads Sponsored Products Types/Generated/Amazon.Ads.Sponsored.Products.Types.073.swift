import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCampaignOptimizations: Hashable, Sendable, JSON.Coded {
        @Named("bidSettings")
        public var bidSettings: Amazon.Ads.Sponsored.Products.UpdateBidSettings?
        @Named("budgetSettings")
        public var budgetSettings: Amazon.Ads.Sponsored.Products.UpdateBudgetSettings?

        public init(bidSettings: Amazon.Ads.Sponsored.Products.UpdateBidSettings? = nil, budgetSettings: Amazon.Ads.Sponsored.Products.UpdateBudgetSettings? = nil) {
            self.bidSettings = bidSettings
            self.budgetSettings = budgetSettings
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCampaignOptimizations: Hashable, Sendable, JSON.Coded {
        @Named("bidSettings")
        public var bidSettings: Amazon.Ads.Sponsored.Products.CreateBidSettings?
        @Named("budgetSettings")
        public var budgetSettings: Amazon.Ads.Sponsored.Products.CreateBudgetSettings?

        public init(bidSettings: Amazon.Ads.Sponsored.Products.CreateBidSettings? = nil, budgetSettings: Amazon.Ads.Sponsored.Products.CreateBudgetSettings? = nil) {
            self.bidSettings = bidSettings
            self.budgetSettings = budgetSettings
        }
    }
}

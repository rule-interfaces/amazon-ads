import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCampaignOptimizations: Hashable, Sendable, JSON.Coded {
        @Named("bidSettings")
        public var bidSettings: Amazon.Ads.Sponsored.Brands.CreateBidSettings?
        @Named("goalSettings")
        public var goalSettings: Amazon.Ads.Sponsored.Brands.CreateGoalSettings?

        public init(bidSettings: Amazon.Ads.Sponsored.Brands.CreateBidSettings? = nil, goalSettings: Amazon.Ads.Sponsored.Brands.CreateGoalSettings? = nil) {
            self.bidSettings = bidSettings
            self.goalSettings = goalSettings
        }
    }
}

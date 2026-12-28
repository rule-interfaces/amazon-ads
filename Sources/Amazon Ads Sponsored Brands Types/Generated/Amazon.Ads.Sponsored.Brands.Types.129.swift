import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignOptimizations: Hashable, Sendable, JSON.Coded {
        @Named("bidSettings")
        public var bidSettings: Amazon.Ads.Sponsored.Brands.BidSettings?
        @Named("goalSettings")
        public var goalSettings: Amazon.Ads.Sponsored.Brands.GoalSettings?

        public init(bidSettings: Amazon.Ads.Sponsored.Brands.BidSettings? = nil, goalSettings: Amazon.Ads.Sponsored.Brands.GoalSettings? = nil) {
            self.bidSettings = bidSettings
            self.goalSettings = goalSettings
        }
    }
}

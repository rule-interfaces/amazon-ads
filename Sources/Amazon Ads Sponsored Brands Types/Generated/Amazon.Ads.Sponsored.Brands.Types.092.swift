import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCampaignOptimizations: Hashable, Sendable, JSON.Coded {
        @Named("bidSettings")
        public var bidSettings: Amazon.Ads.Sponsored.Brands.UpdateBidSettings?

        public init(bidSettings: Amazon.Ads.Sponsored.Brands.UpdateBidSettings? = nil) {
            self.bidSettings = bidSettings
        }
    }
}

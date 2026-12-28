import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCampaignOptimizations: Hashable, Sendable, JSON.Coded {
        @Named("bidSettings")
        public var bidSettings: Amazon.Ads.Sponsored.Products.Global.UpdateBidSettings?

        public init(bidSettings: Amazon.Ads.Sponsored.Products.Global.UpdateBidSettings? = nil) {
            self.bidSettings = bidSettings
        }
    }
}

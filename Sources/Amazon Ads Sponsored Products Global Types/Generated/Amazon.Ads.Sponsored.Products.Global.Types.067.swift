import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCampaignOptimizations: Hashable, Sendable, JSON.Coded {
        @Named("bidSettings")
        public var bidSettings: Amazon.Ads.Sponsored.Products.Global.CreateBidSettings?

        public init(bidSettings: Amazon.Ads.Sponsored.Products.Global.CreateBidSettings? = nil) {
            self.bidSettings = bidSettings
        }
    }
}

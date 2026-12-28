public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignPartialIndex: Hashable, Sendable, JSON.Coded {
        public var campaign: Amazon.Ads.Sponsored.Products.Global.Campaign
        public var errors: [Amazon.Ads.Sponsored.Products.Global.Error]
        public var index: Int32

        public init(campaign: Amazon.Ads.Sponsored.Products.Global.Campaign, errors: [Amazon.Ads.Sponsored.Products.Global.Error], index: Int32) {
            self.campaign = campaign
            self.errors = errors
            self.index = index
        }
    }
}

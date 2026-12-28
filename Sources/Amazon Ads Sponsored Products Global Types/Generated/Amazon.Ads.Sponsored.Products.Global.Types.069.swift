public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        public var campaign: Amazon.Ads.Sponsored.Products.Global.Campaign
        public var index: Int32

        public init(campaign: Amazon.Ads.Sponsored.Products.Global.Campaign, index: Int32) {
            self.campaign = campaign
            self.index = index
        }
    }
}

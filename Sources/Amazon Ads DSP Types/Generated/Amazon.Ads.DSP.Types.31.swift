public import Amazon_Ads_DSP_Types_1
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        public var campaign: Amazon.Ads.DSP.Campaign
        public var index: Int32

        public init(campaign: Amazon.Ads.DSP.Campaign, index: Int32) {
            self.campaign = campaign
            self.index = index
        }
    }
}

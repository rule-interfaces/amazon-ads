public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignForecastMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        @Named("campaignForecast")
        public var campaignForecast: Amazon.Ads.DSP.CampaignForecast
        public var index: Int32

        @inline(never)
        public init(campaignForecast: Amazon.Ads.DSP.CampaignForecast, index: Int32) {
            self.campaignForecast = campaignForecast
            self.index = index
        }
    }
}

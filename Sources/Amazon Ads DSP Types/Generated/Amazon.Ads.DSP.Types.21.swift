public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignForecastDescription: Hashable, Sendable, JSON.Coded {
        @Named("campaignId")
        public var campaignId: String
        @Named("enabledFeatures")
        public var enabledFeatures: Amazon.Ads.DSP.EnabledFeaturesInCampaignForecast?
        @Named("flightIds")
        public var flightIds: [String]?
        @Named("replanningSettings")
        public var replanningSettings: Amazon.Ads.DSP.ReplanningSettings?

        @inline(never)
        public init(
            campaignId: String,
            enabledFeatures: Amazon.Ads.DSP.EnabledFeaturesInCampaignForecast? = nil,
            flightIds: [String]? = nil,
            replanningSettings: Amazon.Ads.DSP.ReplanningSettings? = nil
        ) {
            self.campaignId = campaignId
            self.enabledFeatures = enabledFeatures
            self.flightIds = flightIds
            self.replanningSettings = replanningSettings
        }
    }
}

public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnabledFeaturesInCampaignForecast: Hashable, Sendable, JSON.Coded {
        @Named("campaignSettingsCache")
        public var campaignSettingsCache: Bool?
        public var curve: Bool?
        @Named("deliveryMetrics")
        public var deliveryMetrics: Bool?
        public var insights: Bool?
        public var metrics: Amazon.Ads.DSP.ForecastMetricsDescription?
        public var replanning: Bool?

        public init(
            campaignSettingsCache: Bool? = nil,
            curve: Bool? = nil,
            deliveryMetrics: Bool? = nil,
            insights: Bool? = nil,
            metrics: Amazon.Ads.DSP.ForecastMetricsDescription? = nil,
            replanning: Bool? = nil
        ) {
            self.campaignSettingsCache = campaignSettingsCache
            self.curve = curve
            self.deliveryMetrics = deliveryMetrics
            self.insights = insights
            self.metrics = metrics
            self.replanning = replanning
        }
    }
}

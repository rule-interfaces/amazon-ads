public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplanningSettings: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: [Amazon.Ads.DSP.ForecastAdGroup]?
        public var campaign: Amazon.Ads.DSP.ForecastCampaign?
        public var flights: [Amazon.Ads.DSP.ForecastFlight]?
        public var tags: [Amazon.Ads.DSP.Tag]?
        public var targets: [Amazon.Ads.DSP.ForecastTarget]?

        @inline(never)
        public init(
            adGroups: [Amazon.Ads.DSP.ForecastAdGroup]? = nil,
            campaign: Amazon.Ads.DSP.ForecastCampaign? = nil,
            flights: [Amazon.Ads.DSP.ForecastFlight]? = nil,
            tags: [Amazon.Ads.DSP.Tag]? = nil,
            targets: [Amazon.Ads.DSP.ForecastTarget]? = nil
        ) {
            self.adGroups = adGroups
            self.campaign = campaign
            self.flights = flights
            self.tags = tags
            self.targets = targets
        }
    }
}

public import Amazon_Ads_DSP_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignForecast: Hashable, Sendable, JSON.Coded {
        @Named("campaignDisplayName")
        public var campaignDisplayName: String
        @Named("campaignForecastDescription")
        public var campaignForecastDescription: Amazon.Ads.DSP.CampaignForecastDescription
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("availableForecastFlights")
        public var availableForecastFlights: [Amazon.Ads.DSP.ForecastFlight]?
        @Named("campaignGoalSettings")
        public var campaignGoalSettings: Amazon.Ads.DSP.GoalSettings?
        @Named("flightForecasts")
        public var flightForecasts: [Amazon.Ads.DSP.FlightForecast]?
        @Named("hasExistingGuidance")
        public var hasExistingGuidance: Bool?

        @inline(never)
        public init(
            campaignDisplayName: String,
            campaignForecastDescription: Amazon.Ads.DSP.CampaignForecastDescription,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            availableForecastFlights: [Amazon.Ads.DSP.ForecastFlight]? = nil,
            campaignGoalSettings: Amazon.Ads.DSP.GoalSettings? = nil,
            flightForecasts: [Amazon.Ads.DSP.FlightForecast]? = nil,
            hasExistingGuidance: Bool? = nil
        ) {
            self.campaignDisplayName = campaignDisplayName
            self.campaignForecastDescription = campaignForecastDescription
            self.creationDateTime = creationDateTime
            self.availableForecastFlights = availableForecastFlights
            self.campaignGoalSettings = campaignGoalSettings
            self.flightForecasts = flightForecasts
            self.hasExistingGuidance = hasExistingGuidance
        }
    }
}

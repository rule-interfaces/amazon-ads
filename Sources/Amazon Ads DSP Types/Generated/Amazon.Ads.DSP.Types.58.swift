public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForecastFlight: Hashable, Sendable, JSON.Coded {
        public var budget: Amazon.Ads.DSP.ForecastFlightBudget
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("flightId")
        public var flightId: String?

        public init(
            budget: Amazon.Ads.DSP.ForecastFlightBudget,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            flightId: String? = nil
        ) {
            self.budget = budget
            self.endDateTime = endDateTime
            self.startDateTime = startDateTime
            self.flightId = flightId
        }
    }
}

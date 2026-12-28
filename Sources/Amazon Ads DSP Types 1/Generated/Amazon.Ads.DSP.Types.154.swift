import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDspContentRating: Hashable, Sendable, JSON.Coded {
        @Named("dspContentRating")
        public var dspContentRating: Amazon.Ads.DSP.CreateDspContentRating.DspContentRating

        public init(dspContentRating: Amazon.Ads.DSP.CreateDspContentRating.DspContentRating) {
            self.dspContentRating = dspContentRating
        }
    }
}

extension Amazon.Ads.DSP.CreateDspContentRating.DspContentRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RATING_NOT_AVAILABLE": .ratingNotAvailable
            case "SUITABLE_FOR_ADULTS": .suitableForAdults
            case "SUITABLE_FOR_ALL_AUDIENCES": .suitableForAllAudiences
            case "SUITABLE_FOR_MATURE_AUDIENCES": .suitableForMatureAudiences
            case "SUITABLE_FOR_MOST_AUDIENCES_WITH_PARENTAL_GUIDANCE": .suitableForMostAudiencesWithParentalGuidance
            case "SUITABLE_FOR_TEEN_AND_OLDER_AUDIENCES": .suitableForTeenAndOlderAudiences
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ratingNotAvailable: "RATING_NOT_AVAILABLE"
        case .suitableForAdults: "SUITABLE_FOR_ADULTS"
        case .suitableForAllAudiences: "SUITABLE_FOR_ALL_AUDIENCES"
        case .suitableForMatureAudiences: "SUITABLE_FOR_MATURE_AUDIENCES"
        case .suitableForMostAudiencesWithParentalGuidance: "SUITABLE_FOR_MOST_AUDIENCES_WITH_PARENTAL_GUIDANCE"
        case .suitableForTeenAndOlderAudiences: "SUITABLE_FOR_TEEN_AND_OLDER_AUDIENCES"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateDspContentRating {
    public enum DspContentRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ratingNotAvailable
        case suitableForAdults
        case suitableForAllAudiences
        case suitableForMatureAudiences
        case suitableForMostAudiencesWithParentalGuidance
        case suitableForTeenAndOlderAudiences
        case other(String)
    }
}

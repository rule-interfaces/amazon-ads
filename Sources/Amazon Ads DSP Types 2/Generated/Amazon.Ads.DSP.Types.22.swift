public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateContentRatingTarget: Hashable, Sendable, JSON.Coded {
        @Named("contentRatingType")
        public var contentRatingType: Amazon.Ads.DSP.CreateContentRatingTarget.ContentRatingType
        @Named("contentRatingTypeDetails")
        public var contentRatingTypeDetails: Amazon.Ads.DSP.CreateContentRating

        public init(contentRatingType: Amazon.Ads.DSP.CreateContentRatingTarget.ContentRatingType, contentRatingTypeDetails: Amazon.Ads.DSP.CreateContentRating) {
            self.contentRatingType = contentRatingType
            self.contentRatingTypeDetails = contentRatingTypeDetails
        }
    }
}

extension Amazon.Ads.DSP.CreateContentRatingTarget.ContentRatingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DSP_CONTENT_RATING": .dspContentRating
            case "TWITCH_CONTENT_RATING": .twitchContentRating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dspContentRating: "DSP_CONTENT_RATING"
        case .twitchContentRating: "TWITCH_CONTENT_RATING"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateContentRatingTarget {
    public enum ContentRatingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dspContentRating
        case twitchContentRating
        case other(String)
    }
}

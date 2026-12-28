import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwitchContentRating: Hashable, Sendable, JSON.Coded {
        @Named("twitchContentRating")
        public var twitchContentRating: Amazon.Ads.DSP.TwitchContentRating.TwitchContentRatingValue

        public init(twitchContentRating: Amazon.Ads.DSP.TwitchContentRating.TwitchContentRatingValue) {
            self.twitchContentRating = twitchContentRating
        }
    }
}

extension Amazon.Ads.DSP.TwitchContentRating.TwitchContentRatingValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TWITCH_MODERATE": .twitchModerate
            case "TWITCH_RESTRICTIVE": .twitchRestrictive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .twitchModerate: "TWITCH_MODERATE"
        case .twitchRestrictive: "TWITCH_RESTRICTIVE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.TwitchContentRating {
    public enum TwitchContentRatingValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twitchModerate
        case twitchRestrictive
        case other(String)
    }
}

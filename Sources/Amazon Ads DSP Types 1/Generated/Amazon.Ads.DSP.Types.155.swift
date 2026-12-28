import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTwitchContentRating: Hashable, Sendable, JSON.Coded {
        @Named("twitchContentRating")
        public var twitchContentRating: Amazon.Ads.DSP.CreateTwitchContentRating.TwitchContentRating

        public init(twitchContentRating: Amazon.Ads.DSP.CreateTwitchContentRating.TwitchContentRating) {
            self.twitchContentRating = twitchContentRating
        }
    }
}

extension Amazon.Ads.DSP.CreateTwitchContentRating.TwitchContentRating {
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

extension Amazon.Ads.DSP.CreateTwitchContentRating {
    public enum TwitchContentRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twitchModerate
        case twitchRestrictive
        case other(String)
    }
}

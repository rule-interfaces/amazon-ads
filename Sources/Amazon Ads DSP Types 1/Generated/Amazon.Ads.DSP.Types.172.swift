import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum ContentRating: Hashable, Sendable, JSON.Coded {
        indirect case dspContentRating(Amazon.Ads.DSP.ContentRating.DspContentRating)
        indirect case twitchContentRating(Amazon.Ads.DSP.ContentRating.TwitchContentRating)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.ContentRating {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["dspContentRating"]) { return .dspContentRating(try Amazon.Ads.DSP.ContentRating.DspContentRating.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["twitchContentRating"]) { return .twitchContentRating(try Amazon.Ads.DSP.ContentRating.TwitchContentRating.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dspContentRating(let value): try Amazon.Ads.DSP.ContentRating.DspContentRating.coder.json(value)
                case .twitchContentRating(let value): try Amazon.Ads.DSP.ContentRating.TwitchContentRating.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.ContentRating {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DspContentRating: Hashable, Sendable, JSON.Coded {
        @Named("dspContentRating")
        public var dspContentRating: Amazon.Ads.DSP.DspContentRating

        public init(dspContentRating: Amazon.Ads.DSP.DspContentRating) {
            self.dspContentRating = dspContentRating
        }
    }
}

extension Amazon.Ads.DSP.ContentRating {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwitchContentRating: Hashable, Sendable, JSON.Coded {
        @Named("twitchContentRating")
        public var twitchContentRating: Amazon.Ads.DSP.TwitchContentRating

        public init(twitchContentRating: Amazon.Ads.DSP.TwitchContentRating) {
            self.twitchContentRating = twitchContentRating
        }
    }
}

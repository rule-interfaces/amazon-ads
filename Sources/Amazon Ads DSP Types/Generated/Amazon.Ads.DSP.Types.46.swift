public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum Creative: Hashable, Sendable, JSON.Coded {
        indirect case audioCreative(Amazon.Ads.DSP.Creative.AudioCreative)
        indirect case componentCreative(Amazon.Ads.DSP.Creative.ComponentCreative)
        indirect case displayCreative(Amazon.Ads.DSP.Creative.DisplayCreative)
        indirect case thirdPartyCreative(Amazon.Ads.DSP.Creative.ThirdPartyCreative)
        indirect case videoCreative(Amazon.Ads.DSP.Creative.VideoCreative)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.Creative.AudioCreative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioCreativeValue: Hashable, Sendable, JSON.Coded {
        @Named("standardAudioSettings")
        public var standardAudioSettings: Amazon.Ads.DSP.StandardAudioExperienceSettings

        public init(standardAudioSettings: Amazon.Ads.DSP.StandardAudioExperienceSettings) {
            self.standardAudioSettings = standardAudioSettings
        }
    }
}

extension Amazon.Ads.DSP.Creative {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["audioCreative"]) { return .audioCreative(try Amazon.Ads.DSP.Creative.AudioCreative.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["componentCreative"]) { return .componentCreative(try Amazon.Ads.DSP.Creative.ComponentCreative.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["displayCreative"]) { return .displayCreative(try Amazon.Ads.DSP.Creative.DisplayCreative.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["thirdPartyCreative"]) { return .thirdPartyCreative(try Amazon.Ads.DSP.Creative.ThirdPartyCreative.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["videoCreative"]) { return .videoCreative(try Amazon.Ads.DSP.Creative.VideoCreative.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .audioCreative(let value): try Amazon.Ads.DSP.Creative.AudioCreative.coder.json(value)
                case .componentCreative(let value): try Amazon.Ads.DSP.Creative.ComponentCreative.coder.json(value)
                case .displayCreative(let value): try Amazon.Ads.DSP.Creative.DisplayCreative.coder.json(value)
                case .thirdPartyCreative(let value): try Amazon.Ads.DSP.Creative.ThirdPartyCreative.coder.json(value)
                case .videoCreative(let value): try Amazon.Ads.DSP.Creative.VideoCreative.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.Creative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioCreative: Hashable, Sendable, JSON.Coded {
        @Named("audioCreative")
        public var audioCreative: Amazon.Ads.DSP.Creative.AudioCreative.AudioCreativeValue

        public init(audioCreative: Amazon.Ads.DSP.Creative.AudioCreative.AudioCreativeValue) {
            self.audioCreative = audioCreative
        }
    }
}

extension Amazon.Ads.DSP.Creative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentCreative: Hashable, Sendable, JSON.Coded {
        @Named("componentCreative")
        public var componentCreative: Amazon.Ads.DSP.ComponentCreative

        @inline(never)
        public init(componentCreative: Amazon.Ads.DSP.ComponentCreative) {
            self.componentCreative = componentCreative
        }
    }
}

extension Amazon.Ads.DSP.Creative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisplayCreative: Hashable, Sendable, JSON.Coded {
        @Named("displayCreative")
        public var displayCreative: Amazon.Ads.DSP.DisplayCreative

        public init(displayCreative: Amazon.Ads.DSP.DisplayCreative) {
            self.displayCreative = displayCreative
        }
    }
}

extension Amazon.Ads.DSP.Creative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyCreative: Hashable, Sendable, JSON.Coded {
        @Named("thirdPartyCreative")
        public var thirdPartyCreative: Amazon.Ads.DSP.ThirdPartyCreative

        public init(thirdPartyCreative: Amazon.Ads.DSP.ThirdPartyCreative) {
            self.thirdPartyCreative = thirdPartyCreative
        }
    }
}

extension Amazon.Ads.DSP.Creative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoCreative: Hashable, Sendable, JSON.Coded {
        @Named("videoCreative")
        public var videoCreative: Amazon.Ads.DSP.VideoCreative

        public init(videoCreative: Amazon.Ads.DSP.VideoCreative) {
            self.videoCreative = videoCreative
        }
    }
}

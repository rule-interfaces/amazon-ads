public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum CreateCreative: Hashable, Sendable, JSON.Coded {
        indirect case audioCreative(Amazon.Ads.DSP.CreateCreative.AudioCreative)
        indirect case displayCreative(Amazon.Ads.DSP.CreateCreative.DisplayCreative)
        indirect case thirdPartyCreative(Amazon.Ads.DSP.CreateCreative.ThirdPartyCreative)
        indirect case videoCreative(Amazon.Ads.DSP.CreateCreative.VideoCreative)
        indirect case componentCreative(Amazon.Ads.DSP.CreateCreative.ComponentCreative)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.CreateCreative.AudioCreative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioCreativeValue: Hashable, Sendable, JSON.Coded {
        @Named("standardAudioSettings")
        public var standardAudioSettings: Amazon.Ads.DSP.CreateStandardAudioExperienceSettings

        public init(standardAudioSettings: Amazon.Ads.DSP.CreateStandardAudioExperienceSettings) {
            self.standardAudioSettings = standardAudioSettings
        }
    }
}

extension Amazon.Ads.DSP.CreateCreative {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["audioCreative"]) { return .audioCreative(try Amazon.Ads.DSP.CreateCreative.AudioCreative.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["displayCreative"]) { return .displayCreative(try Amazon.Ads.DSP.CreateCreative.DisplayCreative.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["thirdPartyCreative"]) { return .thirdPartyCreative(try Amazon.Ads.DSP.CreateCreative.ThirdPartyCreative.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["videoCreative"]) { return .videoCreative(try Amazon.Ads.DSP.CreateCreative.VideoCreative.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["componentCreative"]) { return .componentCreative(try Amazon.Ads.DSP.CreateCreative.ComponentCreative.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .audioCreative(let value): try Amazon.Ads.DSP.CreateCreative.AudioCreative.coder.json(value)
                case .displayCreative(let value): try Amazon.Ads.DSP.CreateCreative.DisplayCreative.coder.json(value)
                case .thirdPartyCreative(let value): try Amazon.Ads.DSP.CreateCreative.ThirdPartyCreative.coder.json(value)
                case .videoCreative(let value): try Amazon.Ads.DSP.CreateCreative.VideoCreative.coder.json(value)
                case .componentCreative(let value): try Amazon.Ads.DSP.CreateCreative.ComponentCreative.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.CreateCreative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioCreative: Hashable, Sendable, JSON.Coded {
        @Named("audioCreative")
        public var audioCreative: Amazon.Ads.DSP.CreateCreative.AudioCreative.AudioCreativeValue

        public init(audioCreative: Amazon.Ads.DSP.CreateCreative.AudioCreative.AudioCreativeValue) {
            self.audioCreative = audioCreative
        }
    }
}

extension Amazon.Ads.DSP.CreateCreative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisplayCreative: Hashable, Sendable, JSON.Coded {
        @Named("displayCreative")
        public var displayCreative: Amazon.Ads.DSP.CreateDisplayCreative

        public init(displayCreative: Amazon.Ads.DSP.CreateDisplayCreative) {
            self.displayCreative = displayCreative
        }
    }
}

extension Amazon.Ads.DSP.CreateCreative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyCreative: Hashable, Sendable, JSON.Coded {
        @Named("thirdPartyCreative")
        public var thirdPartyCreative: Amazon.Ads.DSP.CreateThirdPartyCreative

        public init(thirdPartyCreative: Amazon.Ads.DSP.CreateThirdPartyCreative) {
            self.thirdPartyCreative = thirdPartyCreative
        }
    }
}

extension Amazon.Ads.DSP.CreateCreative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoCreative: Hashable, Sendable, JSON.Coded {
        @Named("videoCreative")
        public var videoCreative: Amazon.Ads.DSP.CreateVideoCreative

        public init(videoCreative: Amazon.Ads.DSP.CreateVideoCreative) {
            self.videoCreative = videoCreative
        }
    }
}

extension Amazon.Ads.DSP.CreateCreative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentCreative: Hashable, Sendable, JSON.Coded {
        @Named("componentCreative")
        public var componentCreative: Amazon.Ads.DSP.CreateComponentCreative

        @inline(never)
        public init(componentCreative: Amazon.Ads.DSP.CreateComponentCreative) {
            self.componentCreative = componentCreative
        }
    }
}

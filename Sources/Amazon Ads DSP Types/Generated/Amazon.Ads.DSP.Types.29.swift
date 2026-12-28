public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum UpdateCreative: Hashable, Sendable, JSON.Coded {
        indirect case audioCreative(Amazon.Ads.DSP.UpdateCreative.AudioCreative)
        indirect case displayCreative(Amazon.Ads.DSP.UpdateCreative.DisplayCreative)
        indirect case thirdPartyCreative(Amazon.Ads.DSP.UpdateCreative.ThirdPartyCreative)
        indirect case videoCreative(Amazon.Ads.DSP.UpdateCreative.VideoCreative)
        indirect case componentCreative(Amazon.Ads.DSP.UpdateCreative.ComponentCreative)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.UpdateCreative.AudioCreative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioCreativeValue: Hashable, Sendable, JSON.Coded {
        @Named("standardAudioSettings")
        public var standardAudioSettings: Amazon.Ads.DSP.UpdateStandardAudioExperienceSettings

        public init(standardAudioSettings: Amazon.Ads.DSP.UpdateStandardAudioExperienceSettings) {
            self.standardAudioSettings = standardAudioSettings
        }
    }
}

extension Amazon.Ads.DSP.UpdateCreative {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["audioCreative"]) { return .audioCreative(try Amazon.Ads.DSP.UpdateCreative.AudioCreative.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["displayCreative"]) { return .displayCreative(try Amazon.Ads.DSP.UpdateCreative.DisplayCreative.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["thirdPartyCreative"]) { return .thirdPartyCreative(try Amazon.Ads.DSP.UpdateCreative.ThirdPartyCreative.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["videoCreative"]) { return .videoCreative(try Amazon.Ads.DSP.UpdateCreative.VideoCreative.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["componentCreative"]) { return .componentCreative(try Amazon.Ads.DSP.UpdateCreative.ComponentCreative.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .audioCreative(let value): try Amazon.Ads.DSP.UpdateCreative.AudioCreative.coder.json(value)
                case .displayCreative(let value): try Amazon.Ads.DSP.UpdateCreative.DisplayCreative.coder.json(value)
                case .thirdPartyCreative(let value): try Amazon.Ads.DSP.UpdateCreative.ThirdPartyCreative.coder.json(value)
                case .videoCreative(let value): try Amazon.Ads.DSP.UpdateCreative.VideoCreative.coder.json(value)
                case .componentCreative(let value): try Amazon.Ads.DSP.UpdateCreative.ComponentCreative.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.UpdateCreative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioCreative: Hashable, Sendable, JSON.Coded {
        @Named("audioCreative")
        public var audioCreative: Amazon.Ads.DSP.UpdateCreative.AudioCreative.AudioCreativeValue

        public init(audioCreative: Amazon.Ads.DSP.UpdateCreative.AudioCreative.AudioCreativeValue) {
            self.audioCreative = audioCreative
        }
    }
}

extension Amazon.Ads.DSP.UpdateCreative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisplayCreative: Hashable, Sendable, JSON.Coded {
        @Named("displayCreative")
        public var displayCreative: Amazon.Ads.DSP.UpdateDisplayCreative

        public init(displayCreative: Amazon.Ads.DSP.UpdateDisplayCreative) {
            self.displayCreative = displayCreative
        }
    }
}

extension Amazon.Ads.DSP.UpdateCreative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyCreative: Hashable, Sendable, JSON.Coded {
        @Named("thirdPartyCreative")
        public var thirdPartyCreative: Amazon.Ads.DSP.UpdateThirdPartyCreative

        public init(thirdPartyCreative: Amazon.Ads.DSP.UpdateThirdPartyCreative) {
            self.thirdPartyCreative = thirdPartyCreative
        }
    }
}

extension Amazon.Ads.DSP.UpdateCreative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoCreative: Hashable, Sendable, JSON.Coded {
        @Named("videoCreative")
        public var videoCreative: Amazon.Ads.DSP.UpdateVideoCreative

        public init(videoCreative: Amazon.Ads.DSP.UpdateVideoCreative) {
            self.videoCreative = videoCreative
        }
    }
}

extension Amazon.Ads.DSP.UpdateCreative {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentCreative: Hashable, Sendable, JSON.Coded {
        @Named("componentCreative")
        public var componentCreative: Amazon.Ads.DSP.UpdateComponentCreative

        @inline(never)
        public init(componentCreative: Amazon.Ads.DSP.UpdateComponentCreative) {
            self.componentCreative = componentCreative
        }
    }
}

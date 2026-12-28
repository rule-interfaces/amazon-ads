import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    public enum AdExtensionSettings: Hashable, Sendable, JSON.Coded {
        indirect case promptExtension(Amazon.Ads.Sponsored.Products.AdExtensionSettings.PromptExtension)
        indirect case videoExtension(Amazon.Ads.Sponsored.Products.AdExtensionSettings.VideoExtension)
        case other(JSON)
    }
}

extension Amazon.Ads.Sponsored.Products.AdExtensionSettings {
    public static var coder: Amazon.Ads.Sponsored.Products.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.Sponsored.Products.has(json, ["promptExtension"]) {
                    return .promptExtension(try Amazon.Ads.Sponsored.Products.AdExtensionSettings.PromptExtension.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.has(json, ["videoExtension"]) {
                    return .videoExtension(try Amazon.Ads.Sponsored.Products.AdExtensionSettings.VideoExtension.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .promptExtension(let value): try Amazon.Ads.Sponsored.Products.AdExtensionSettings.PromptExtension.coder.json(value)
                case .videoExtension(let value): try Amazon.Ads.Sponsored.Products.AdExtensionSettings.VideoExtension.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.Sponsored.Products.AdExtensionSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptExtension: Hashable, Sendable, JSON.Coded {
        @Named("promptExtension")
        public var promptExtension: Amazon.Ads.Sponsored.Products.PromptExtension

        public init(promptExtension: Amazon.Ads.Sponsored.Products.PromptExtension) {
            self.promptExtension = promptExtension
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdExtensionSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoExtension: Hashable, Sendable, JSON.Coded {
        @Named("videoExtension")
        public var videoExtension: Amazon.Ads.Sponsored.Products.VideoExtension

        public init(videoExtension: Amazon.Ads.Sponsored.Products.VideoExtension) {
            self.videoExtension = videoExtension
        }
    }
}

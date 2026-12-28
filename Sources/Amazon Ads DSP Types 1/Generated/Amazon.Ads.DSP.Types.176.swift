import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateClickToUrlDisplayCallToActionSettings: Hashable, Sendable, JSON.Coded {
        @Named("deepLinkingBehavior")
        public var deepLinkingBehavior: Amazon.Ads.DSP.CreateClickToUrlDisplayCallToActionSettings.DeepLinkingBehavior
        public var url: String

        public init(deepLinkingBehavior: Amazon.Ads.DSP.CreateClickToUrlDisplayCallToActionSettings.DeepLinkingBehavior, url: String) {
            self.deepLinkingBehavior = deepLinkingBehavior
            self.url = url
        }
    }
}

extension Amazon.Ads.DSP.CreateClickToUrlDisplayCallToActionSettings.DeepLinkingBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ENABLED": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .enabled: "ENABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateClickToUrlDisplayCallToActionSettings {
    public enum DeepLinkingBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

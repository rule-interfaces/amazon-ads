import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBrandStoreCallToActionSettings: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("callToActionType")
        public var callToActionType: [Amazon.Ads.DSP.CreateBrandStoreCallToActionSettings.CallToActionType]?
        @Named("deepLinkingBehavior")
        public var deepLinkingBehavior: Amazon.Ads.DSP.CreateBrandStoreCallToActionSettings.DeepLinkingBehavior?

        public init(
            url: String,
            callToActionType: [Amazon.Ads.DSP.CreateBrandStoreCallToActionSettings.CallToActionType]? = nil,
            deepLinkingBehavior: Amazon.Ads.DSP.CreateBrandStoreCallToActionSettings.DeepLinkingBehavior? = nil
        ) {
            self.url = url
            self.callToActionType = callToActionType
            self.deepLinkingBehavior = deepLinkingBehavior
        }
    }
}

extension Amazon.Ads.DSP.CreateBrandStoreCallToActionSettings.CallToActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUY_NOW": .buyNow
            case "DISCOVER_MORE": .discoverMore
            case "LEARN_MORE": .learnMore
            case "SEE_DETAILS": .seeDetails
            case "SHOP_NOW": .shopNow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyNow: "BUY_NOW"
        case .discoverMore: "DISCOVER_MORE"
        case .learnMore: "LEARN_MORE"
        case .seeDetails: "SEE_DETAILS"
        case .shopNow: "SHOP_NOW"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateBrandStoreCallToActionSettings.DeepLinkingBehavior {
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

extension Amazon.Ads.DSP.CreateBrandStoreCallToActionSettings {
    public enum CallToActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyNow
        case discoverMore
        case learnMore
        case seeDetails
        case shopNow
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateBrandStoreCallToActionSettings {
    public enum DeepLinkingBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

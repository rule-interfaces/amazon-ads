import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAssetBasedCreativeCallToActionSettings: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("callToActionType")
        public var callToActionType: [Amazon.Ads.DSP.CreateAssetBasedCreativeCallToActionSettings.CallToActionType]?
        @Named("deepLinkingBehavior")
        public var deepLinkingBehavior: Amazon.Ads.DSP.CreateAssetBasedCreativeCallToActionSettings.DeepLinkingBehavior?

        public init(
            url: String,
            callToActionType: [Amazon.Ads.DSP.CreateAssetBasedCreativeCallToActionSettings.CallToActionType]? = nil,
            deepLinkingBehavior: Amazon.Ads.DSP.CreateAssetBasedCreativeCallToActionSettings.DeepLinkingBehavior? = nil
        ) {
            self.url = url
            self.callToActionType = callToActionType
            self.deepLinkingBehavior = deepLinkingBehavior
        }
    }
}

extension Amazon.Ads.DSP.CreateAssetBasedCreativeCallToActionSettings.CallToActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOOK_NOW": .bookNow
            case "BUY_NOW": .buyNow
            case "DISCOVER_MORE": .discoverMore
            case "DOWNLOAD_NOW": .downloadNow
            case "EXPLORE_NOW": .exploreNow
            case "GET_APP": .getApp
            case "GET_QUOTE": .getQuote
            case "LEARN_MORE": .learnMore
            case "PRE_ORDER_NOW": .preOrderNow
            case "SEE_DETAILS": .seeDetails
            case "SHOP_NOW": .shopNow
            case "SIGN_UP_NOW": .signUpNow
            case "SUBSCRIBE_NOW": .subscribeNow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bookNow: "BOOK_NOW"
        case .buyNow: "BUY_NOW"
        case .discoverMore: "DISCOVER_MORE"
        case .downloadNow: "DOWNLOAD_NOW"
        case .exploreNow: "EXPLORE_NOW"
        case .getApp: "GET_APP"
        case .getQuote: "GET_QUOTE"
        case .learnMore: "LEARN_MORE"
        case .preOrderNow: "PRE_ORDER_NOW"
        case .seeDetails: "SEE_DETAILS"
        case .shopNow: "SHOP_NOW"
        case .signUpNow: "SIGN_UP_NOW"
        case .subscribeNow: "SUBSCRIBE_NOW"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateAssetBasedCreativeCallToActionSettings.DeepLinkingBehavior {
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

extension Amazon.Ads.DSP.CreateAssetBasedCreativeCallToActionSettings {
    public enum CallToActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bookNow
        case buyNow
        case discoverMore
        case downloadNow
        case exploreNow
        case getApp
        case getQuote
        case learnMore
        case preOrderNow
        case seeDetails
        case shopNow
        case signUpNow
        case subscribeNow
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateAssetBasedCreativeCallToActionSettings {
    public enum DeepLinkingBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

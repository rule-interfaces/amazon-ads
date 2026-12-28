public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetCreate: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("adProduct")
        public let adProduct: Amazon.Ads.DSP.TargetCreate.AdProduct
        public var negative: Bool
        public var state: Amazon.Ads.DSP.TargetCreate.State
        @Named("targetDetails")
        public var targetDetails: Amazon.Ads.DSP.CreateTargetDetails
        @Named("targetType")
        public var targetType: Amazon.Ads.DSP.TargetCreate.TargetType

        public init(
            adGroupId: String,
            negative: Bool,
            state: Amazon.Ads.DSP.TargetCreate.State,
            targetDetails: Amazon.Ads.DSP.CreateTargetDetails,
            targetType: Amazon.Ads.DSP.TargetCreate.TargetType
        ) {
            self.adGroupId = adGroupId
            self.negative = negative
            self.state = state
            self.targetDetails = targetDetails
            self.targetType = targetType
            self.adProduct = .amazonDsp
        }

        private init(
            adGroupId: String,
            adProduct: Amazon.Ads.DSP.TargetCreate.AdProduct,
            negative: Bool,
            state: Amazon.Ads.DSP.TargetCreate.State,
            targetDetails: Amazon.Ads.DSP.CreateTargetDetails,
            targetType: Amazon.Ads.DSP.TargetCreate.TargetType
        ) {
            self.adGroupId = adGroupId
            self.adProduct = adProduct
            self.negative = negative
            self.state = state
            self.targetDetails = targetDetails
            self.targetType = targetType
        }
    }
}

extension Amazon.Ads.DSP.TargetCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.TargetCreate.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.TargetCreate.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AD_INITIATION": .adInitiation
            case "AD_PLAYER_SIZE": .adPlayerSize
            case "APP": .app
            case "AUDIENCE": .audience
            case "BRAND_SAFETY_CATEGORY": .brandSafetyCategory
            case "BRAND_SAFETY_TIER": .brandSafetyTier
            case "CONTENT_CATEGORY": .contentCategory
            case "CONTENT_GENRE": .contentGenre
            case "CONTENT_INSTREAM_POSITION": .contentInstreamPosition
            case "CONTENT_OUTSTREAM_POSITION": .contentOutstreamPosition
            case "CONTENT_RATING": .contentRating
            case "DAYPART": .daypart
            case "DEVICE": .device
            case "DOMAIN": .domain
            case "FOLD_POSITION": .foldPosition
            case "INVENTORY_SOURCE": .inventorySource
            case "KEYWORD": .keyword
            case "LOCATION": .location
            case "NATIVE_CONTENT_POSITION": .nativeContentPosition
            case "PLACEMENT_TYPE": .placementType
            case "PRODUCT": .product
            case "PRODUCT_CATEGORY": .productCategory
            case "THEME": .theme
            case "THIRD_PARTY": .thirdParty
            case "VIDEO_AD_FORMAT": .videoAdFormat
            case "VIDEO_CONTENT_DURATION": .videoContentDuration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adInitiation: "AD_INITIATION"
        case .adPlayerSize: "AD_PLAYER_SIZE"
        case .app: "APP"
        case .audience: "AUDIENCE"
        case .brandSafetyCategory: "BRAND_SAFETY_CATEGORY"
        case .brandSafetyTier: "BRAND_SAFETY_TIER"
        case .contentCategory: "CONTENT_CATEGORY"
        case .contentGenre: "CONTENT_GENRE"
        case .contentInstreamPosition: "CONTENT_INSTREAM_POSITION"
        case .contentOutstreamPosition: "CONTENT_OUTSTREAM_POSITION"
        case .contentRating: "CONTENT_RATING"
        case .daypart: "DAYPART"
        case .device: "DEVICE"
        case .domain: "DOMAIN"
        case .foldPosition: "FOLD_POSITION"
        case .inventorySource: "INVENTORY_SOURCE"
        case .keyword: "KEYWORD"
        case .location: "LOCATION"
        case .nativeContentPosition: "NATIVE_CONTENT_POSITION"
        case .placementType: "PLACEMENT_TYPE"
        case .product: "PRODUCT"
        case .productCategory: "PRODUCT_CATEGORY"
        case .theme: "THEME"
        case .thirdParty: "THIRD_PARTY"
        case .videoAdFormat: "VIDEO_AD_FORMAT"
        case .videoContentDuration: "VIDEO_CONTENT_DURATION"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.TargetCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonDsp = "AMAZON_DSP"
    }
}

extension Amazon.Ads.DSP.TargetCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

extension Amazon.Ads.DSP.TargetCreate {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adInitiation
        case adPlayerSize
        case app
        case audience
        case brandSafetyCategory
        case brandSafetyTier
        case contentCategory
        case contentGenre
        case contentInstreamPosition
        case contentOutstreamPosition
        case contentRating
        case daypart
        case device
        case domain
        case foldPosition
        case inventorySource
        case keyword
        case location
        case nativeContentPosition
        case placementType
        case product
        case productCategory
        case theme
        case thirdParty
        case videoAdFormat
        case videoContentDuration
        case other(String)
    }
}

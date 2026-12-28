public import Amazon_Ads_DSP_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("adProduct")
        public let adProduct: Amazon.Ads.DSP.Target.AdProduct
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var negative: Bool
        public var state: Amazon.Ads.DSP.Target.State
        @Named("targetDetails")
        public var targetDetails: Amazon.Ads.DSP.TargetDetails
        @Named("targetId")
        public var targetId: String
        @Named("targetLevel")
        public let targetLevel: Amazon.Ads.DSP.Target.TargetLevel
        @Named("targetType")
        public var targetType: Amazon.Ads.DSP.Target.TargetType
        public var status: Amazon.Ads.DSP.Status?

        public init(
            adGroupId: String,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            negative: Bool,
            state: Amazon.Ads.DSP.Target.State,
            targetDetails: Amazon.Ads.DSP.TargetDetails,
            targetId: String,
            targetType: Amazon.Ads.DSP.Target.TargetType,
            status: Amazon.Ads.DSP.Status? = nil
        ) {
            self.adGroupId = adGroupId
            self.creationDateTime = creationDateTime
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.negative = negative
            self.state = state
            self.targetDetails = targetDetails
            self.targetId = targetId
            self.targetType = targetType
            self.status = status
            self.adProduct = .amazonDsp
            self.targetLevel = .adGroup
        }

        private init(
            adGroupId: String,
            adProduct: Amazon.Ads.DSP.Target.AdProduct,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            negative: Bool,
            state: Amazon.Ads.DSP.Target.State,
            targetDetails: Amazon.Ads.DSP.TargetDetails,
            targetId: String,
            targetLevel: Amazon.Ads.DSP.Target.TargetLevel,
            targetType: Amazon.Ads.DSP.Target.TargetType,
            status: Amazon.Ads.DSP.Status?
        ) {
            self.adGroupId = adGroupId
            self.adProduct = adProduct
            self.creationDateTime = creationDateTime
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.negative = negative
            self.state = state
            self.targetDetails = targetDetails
            self.targetId = targetId
            self.targetLevel = targetLevel
            self.targetType = targetType
            self.status = status
        }
    }
}

extension Amazon.Ads.DSP.Target.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.Target.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARCHIVED": .archived
            case "ENABLED": .enabled
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .archived: "ARCHIVED"
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.Target.TargetLevel {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.Target.TargetType {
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

extension Amazon.Ads.DSP.Target {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonDsp = "AMAZON_DSP"
    }
}

extension Amazon.Ads.DSP.Target {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

extension Amazon.Ads.DSP.Target {
    public enum TargetLevel: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adGroup = "AD_GROUP"
    }
}

extension Amazon.Ads.DSP.Target {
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

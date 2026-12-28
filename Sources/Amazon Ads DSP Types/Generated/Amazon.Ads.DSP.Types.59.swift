public import Amazon_Ads_DSP_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForecastTarget: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String?
        @Named("adProduct")
        public var adProduct: String?
        public var bid: JSON?
        @Named("campaignId")
        public var campaignId: String?
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("globalTargetId")
        public var globalTargetId: String?
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("marketplaceConfigurations")
        public var marketplaceConfigurations: [JSON]?
        @Named("marketplaceScope")
        public var marketplaceScope: String?
        public var marketplaces: [Amazon.Ads.DSP.ForecastTarget.Marketplaces]?
        public var negative: Bool?
        public var state: Amazon.Ads.DSP.ForecastTarget.State?
        public var status: Amazon.Ads.DSP.Status?
        public var tags: [Amazon.Ads.DSP.Tag]?
        @Named("targetDetails")
        public var targetDetails: Amazon.Ads.DSP.TargetDetails?
        @Named("targetId")
        public var targetId: String?
        @Named("targetLevel")
        public var targetLevel: String?
        @Named("targetType")
        public var targetType: Amazon.Ads.DSP.ForecastTarget.TargetType?

        public init(
            adGroupId: String? = nil,
            adProduct: String? = nil,
            bid: JSON? = nil,
            campaignId: String? = nil,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            globalTargetId: String? = nil,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            marketplaceConfigurations: [JSON]? = nil,
            marketplaceScope: String? = nil,
            marketplaces: [Amazon.Ads.DSP.ForecastTarget.Marketplaces]? = nil,
            negative: Bool? = nil,
            state: Amazon.Ads.DSP.ForecastTarget.State? = nil,
            status: Amazon.Ads.DSP.Status? = nil,
            tags: [Amazon.Ads.DSP.Tag]? = nil,
            targetDetails: Amazon.Ads.DSP.TargetDetails? = nil,
            targetId: String? = nil,
            targetLevel: String? = nil,
            targetType: Amazon.Ads.DSP.ForecastTarget.TargetType? = nil
        ) {
            self.adGroupId = adGroupId
            self.adProduct = adProduct
            self.bid = bid
            self.campaignId = campaignId
            self.creationDateTime = creationDateTime
            self.globalTargetId = globalTargetId
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaceConfigurations = marketplaceConfigurations
            self.marketplaceScope = marketplaceScope
            self.marketplaces = marketplaces
            self.negative = negative
            self.state = state
            self.status = status
            self.tags = tags
            self.targetDetails = targetDetails
            self.targetId = targetId
            self.targetLevel = targetLevel
            self.targetType = targetType
        }
    }
}

extension Amazon.Ads.DSP.ForecastTarget.Marketplaces {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AE": .ae
            case "AU": .au
            case "BR": .br
            case "CA": .ca
            case "DE": .de
            case "ES": .es
            case "FR": .fr
            case "GB": .gb
            case "IN": .`in`
            case "IT": .it
            case "JP": .jp
            case "MX": .mx
            case "NL": .nl
            case "SA": .sa
            case "SE": .se
            case "TR": .tr
            case "US": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ae: "AE"
        case .au: "AU"
        case .br: "BR"
        case .ca: "CA"
        case .de: "DE"
        case .es: "ES"
        case .fr: "FR"
        case .gb: "GB"
        case .`in`: "IN"
        case .it: "IT"
        case .jp: "JP"
        case .mx: "MX"
        case .nl: "NL"
        case .sa: "SA"
        case .se: "SE"
        case .tr: "TR"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.ForecastTarget.State {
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

extension Amazon.Ads.DSP.ForecastTarget.TargetType {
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

extension Amazon.Ads.DSP.ForecastTarget {
    public enum Marketplaces: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ae
        case au
        case br
        case ca
        case de
        case es
        case fr
        case gb
        case `in`
        case it
        case jp
        case mx
        case nl
        case sa
        case se
        case tr
        case us
        case other(String)
    }
}

extension Amazon.Ads.DSP.ForecastTarget {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

extension Amazon.Ads.DSP.ForecastTarget {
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

public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.Target.AdProduct
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Products.Target.MarketplaceScope
        public var marketplaces: [Amazon.Ads.Sponsored.Products.Target.Marketplaces]
        public var negative: Bool
        public var state: Amazon.Ads.Sponsored.Products.Target.State
        @Named("targetDetails")
        public var targetDetails: Amazon.Ads.Sponsored.Products.TargetDetails
        @Named("targetId")
        public var targetId: String
        @Named("targetLevel")
        public var targetLevel: Amazon.Ads.Sponsored.Products.Target.TargetLevel
        @Named("targetType")
        public var targetType: Amazon.Ads.Sponsored.Products.Target.TargetType
        @Named("adGroupId")
        public var adGroupId: String?
        public var bid: Amazon.Ads.Sponsored.Products.TargetBid?
        @Named("campaignId")
        public var campaignId: String?
        @Named("globalTargetId")
        public var globalTargetId: String?
        public var status: Amazon.Ads.Sponsored.Products.Status?
        public var tags: [Amazon.Ads.Sponsored.Products.Tag]?

        public init(
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaces: [Amazon.Ads.Sponsored.Products.Target.Marketplaces],
            negative: Bool,
            state: Amazon.Ads.Sponsored.Products.Target.State,
            targetDetails: Amazon.Ads.Sponsored.Products.TargetDetails,
            targetId: String,
            targetLevel: Amazon.Ads.Sponsored.Products.Target.TargetLevel,
            targetType: Amazon.Ads.Sponsored.Products.Target.TargetType,
            adGroupId: String? = nil,
            bid: Amazon.Ads.Sponsored.Products.TargetBid? = nil,
            campaignId: String? = nil,
            globalTargetId: String? = nil,
            status: Amazon.Ads.Sponsored.Products.Status? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Tag]? = nil
        ) {
            self.creationDateTime = creationDateTime
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaces = marketplaces
            self.negative = negative
            self.state = state
            self.targetDetails = targetDetails
            self.targetId = targetId
            self.targetLevel = targetLevel
            self.targetType = targetType
            self.adGroupId = adGroupId
            self.bid = bid
            self.campaignId = campaignId
            self.globalTargetId = globalTargetId
            self.status = status
            self.tags = tags
            self.adProduct = .sponsoredProducts
            self.marketplaceScope = .singleMarketplace
        }

        private init(
            adProduct: Amazon.Ads.Sponsored.Products.Target.AdProduct,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceScope: Amazon.Ads.Sponsored.Products.Target.MarketplaceScope,
            marketplaces: [Amazon.Ads.Sponsored.Products.Target.Marketplaces],
            negative: Bool,
            state: Amazon.Ads.Sponsored.Products.Target.State,
            targetDetails: Amazon.Ads.Sponsored.Products.TargetDetails,
            targetId: String,
            targetLevel: Amazon.Ads.Sponsored.Products.Target.TargetLevel,
            targetType: Amazon.Ads.Sponsored.Products.Target.TargetType,
            adGroupId: String?,
            bid: Amazon.Ads.Sponsored.Products.TargetBid?,
            campaignId: String?,
            globalTargetId: String?,
            status: Amazon.Ads.Sponsored.Products.Status?,
            tags: [Amazon.Ads.Sponsored.Products.Tag]?
        ) {
            self.adProduct = adProduct
            self.creationDateTime = creationDateTime
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaceScope = marketplaceScope
            self.marketplaces = marketplaces
            self.negative = negative
            self.state = state
            self.targetDetails = targetDetails
            self.targetId = targetId
            self.targetLevel = targetLevel
            self.targetType = targetType
            self.adGroupId = adGroupId
            self.bid = bid
            self.campaignId = campaignId
            self.globalTargetId = globalTargetId
            self.status = status
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Target.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Target.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Target.Marketplaces {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AE": .ae
            case "AU": .au
            case "BE": .be
            case "BR": .br
            case "CA": .ca
            case "DE": .de
            case "EG": .eg
            case "ES": .es
            case "FR": .fr
            case "GB": .gb
            case "IE": .ie
            case "IN": .`in`
            case "IT": .it
            case "JP": .jp
            case "MX": .mx
            case "NL": .nl
            case "PL": .pl
            case "SA": .sa
            case "SE": .se
            case "SG": .sg
            case "TR": .tr
            case "US": .us
            case "ZA": .za
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ae: "AE"
        case .au: "AU"
        case .be: "BE"
        case .br: "BR"
        case .ca: "CA"
        case .de: "DE"
        case .eg: "EG"
        case .es: "ES"
        case .fr: "FR"
        case .gb: "GB"
        case .ie: "IE"
        case .`in`: "IN"
        case .it: "IT"
        case .jp: "JP"
        case .mx: "MX"
        case .nl: "NL"
        case .pl: "PL"
        case .sa: "SA"
        case .se: "SE"
        case .sg: "SG"
        case .tr: "TR"
        case .us: "US"
        case .za: "ZA"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Target.State {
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

extension Amazon.Ads.Sponsored.Products.Target.TargetLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AD_GROUP": .adGroup
            case "CAMPAIGN": .campaign
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adGroup: "AD_GROUP"
        case .campaign: "CAMPAIGN"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Target.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEYWORD": .keyword
            case "LOCATION": .location
            case "PRODUCT": .product
            case "PRODUCT_CATEGORY": .productCategory
            case "THEME": .theme
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keyword: "KEYWORD"
        case .location: "LOCATION"
        case .product: "PRODUCT"
        case .productCategory: "PRODUCT_CATEGORY"
        case .theme: "THEME"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Target {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.Target {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case singleMarketplace = "SINGLE_MARKETPLACE"
    }
}

extension Amazon.Ads.Sponsored.Products.Target {
    public enum Marketplaces: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ae
        case au
        case be
        case br
        case ca
        case de
        case eg
        case es
        case fr
        case gb
        case ie
        case `in`
        case it
        case jp
        case mx
        case nl
        case pl
        case sa
        case se
        case sg
        case tr
        case us
        case za
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Target {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Target {
    public enum TargetLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adGroup
        case campaign
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Target {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyword
        case location
        case product
        case productCategory
        case theme
        case other(String)
    }
}

public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.Global.Target.AdProduct
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Products.Global.Target.MarketplaceScope
        public var marketplaces: [Amazon.Ads.Sponsored.Products.Global.Target.Marketplaces]
        public var negative: Bool
        public var state: Amazon.Ads.Sponsored.Products.Global.Target.State
        @Named("targetDetails")
        public var targetDetails: Amazon.Ads.Sponsored.Products.Global.TargetDetails
        @Named("targetId")
        public var targetId: String
        @Named("targetLevel")
        public var targetLevel: Amazon.Ads.Sponsored.Products.Global.Target.TargetLevel
        @Named("targetType")
        public var targetType: Amazon.Ads.Sponsored.Products.Global.Target.TargetType
        @Named("adGroupId")
        public var adGroupId: String?
        public var bid: Amazon.Ads.Sponsored.Products.Global.TargetBid?
        @Named("campaignId")
        public var campaignId: String?
        @Named("marketplaceConfigurations")
        public var marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.MarketplaceTargetConfigurations]?
        public var status: Amazon.Ads.Sponsored.Products.Global.Status?
        public var tags: [Amazon.Ads.Sponsored.Products.Global.Tag]?

        public init(
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.Target.Marketplaces],
            negative: Bool,
            state: Amazon.Ads.Sponsored.Products.Global.Target.State,
            targetDetails: Amazon.Ads.Sponsored.Products.Global.TargetDetails,
            targetId: String,
            targetLevel: Amazon.Ads.Sponsored.Products.Global.Target.TargetLevel,
            targetType: Amazon.Ads.Sponsored.Products.Global.Target.TargetType,
            adGroupId: String? = nil,
            bid: Amazon.Ads.Sponsored.Products.Global.TargetBid? = nil,
            campaignId: String? = nil,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.MarketplaceTargetConfigurations]? = nil,
            status: Amazon.Ads.Sponsored.Products.Global.Status? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Global.Tag]? = nil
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
            self.marketplaceConfigurations = marketplaceConfigurations
            self.status = status
            self.tags = tags
            self.adProduct = .sponsoredProducts
            self.marketplaceScope = .global
        }

        private init(
            adProduct: Amazon.Ads.Sponsored.Products.Global.Target.AdProduct,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceScope: Amazon.Ads.Sponsored.Products.Global.Target.MarketplaceScope,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.Target.Marketplaces],
            negative: Bool,
            state: Amazon.Ads.Sponsored.Products.Global.Target.State,
            targetDetails: Amazon.Ads.Sponsored.Products.Global.TargetDetails,
            targetId: String,
            targetLevel: Amazon.Ads.Sponsored.Products.Global.Target.TargetLevel,
            targetType: Amazon.Ads.Sponsored.Products.Global.Target.TargetType,
            adGroupId: String?,
            bid: Amazon.Ads.Sponsored.Products.Global.TargetBid?,
            campaignId: String?,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.MarketplaceTargetConfigurations]?,
            status: Amazon.Ads.Sponsored.Products.Global.Status?,
            tags: [Amazon.Ads.Sponsored.Products.Global.Tag]?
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
            self.marketplaceConfigurations = marketplaceConfigurations
            self.status = status
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Target.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.Target.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.Target.Marketplaces {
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
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Target.State {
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

extension Amazon.Ads.Sponsored.Products.Global.Target.TargetLevel {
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

extension Amazon.Ads.Sponsored.Products.Global.Target.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEYWORD": .keyword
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
        case .product: "PRODUCT"
        case .productCategory: "PRODUCT_CATEGORY"
        case .theme: "THEME"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Target {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Target {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case global = "GLOBAL"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Target {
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
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Target {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Target {
    public enum TargetLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adGroup
        case campaign
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Target {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyword
        case product
        case productCategory
        case theme
        case other(String)
    }
}

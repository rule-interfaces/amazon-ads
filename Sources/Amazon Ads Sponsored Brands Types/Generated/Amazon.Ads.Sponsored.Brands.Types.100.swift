public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Brands.Target.AdProduct
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Brands.Target.MarketplaceScope
        public var marketplaces: [Amazon.Ads.Sponsored.Brands.Target.Marketplaces]
        public var negative: Bool
        public var state: Amazon.Ads.Sponsored.Brands.Target.State
        @Named("targetDetails")
        public var targetDetails: Amazon.Ads.Sponsored.Brands.TargetDetails
        @Named("targetId")
        public var targetId: String
        @Named("targetLevel")
        public let targetLevel: Amazon.Ads.Sponsored.Brands.Target.TargetLevel
        @Named("targetType")
        public var targetType: Amazon.Ads.Sponsored.Brands.Target.TargetType
        public var bid: Amazon.Ads.Sponsored.Brands.TargetBid?
        @Named("campaignId")
        public var campaignId: String?
        public var status: Amazon.Ads.Sponsored.Brands.Status?

        public init(
            adGroupId: String,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaces: [Amazon.Ads.Sponsored.Brands.Target.Marketplaces],
            negative: Bool,
            state: Amazon.Ads.Sponsored.Brands.Target.State,
            targetDetails: Amazon.Ads.Sponsored.Brands.TargetDetails,
            targetId: String,
            targetType: Amazon.Ads.Sponsored.Brands.Target.TargetType,
            bid: Amazon.Ads.Sponsored.Brands.TargetBid? = nil,
            campaignId: String? = nil,
            status: Amazon.Ads.Sponsored.Brands.Status? = nil
        ) {
            self.adGroupId = adGroupId
            self.creationDateTime = creationDateTime
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaces = marketplaces
            self.negative = negative
            self.state = state
            self.targetDetails = targetDetails
            self.targetId = targetId
            self.targetType = targetType
            self.bid = bid
            self.campaignId = campaignId
            self.status = status
            self.adProduct = .sponsoredBrands
            self.marketplaceScope = .singleMarketplace
            self.targetLevel = .adGroup
        }

        private init(
            adGroupId: String,
            adProduct: Amazon.Ads.Sponsored.Brands.Target.AdProduct,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceScope: Amazon.Ads.Sponsored.Brands.Target.MarketplaceScope,
            marketplaces: [Amazon.Ads.Sponsored.Brands.Target.Marketplaces],
            negative: Bool,
            state: Amazon.Ads.Sponsored.Brands.Target.State,
            targetDetails: Amazon.Ads.Sponsored.Brands.TargetDetails,
            targetId: String,
            targetLevel: Amazon.Ads.Sponsored.Brands.Target.TargetLevel,
            targetType: Amazon.Ads.Sponsored.Brands.Target.TargetType,
            bid: Amazon.Ads.Sponsored.Brands.TargetBid?,
            campaignId: String?,
            status: Amazon.Ads.Sponsored.Brands.Status?
        ) {
            self.adGroupId = adGroupId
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
            self.bid = bid
            self.campaignId = campaignId
            self.status = status
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.Target.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.Target.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.Target.Marketplaces {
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

extension Amazon.Ads.Sponsored.Brands.Target.State {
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

extension Amazon.Ads.Sponsored.Brands.Target.TargetLevel {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.Target.TargetType {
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

extension Amazon.Ads.Sponsored.Brands.Target {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredBrands = "SPONSORED_BRANDS"
    }
}

extension Amazon.Ads.Sponsored.Brands.Target {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case singleMarketplace = "SINGLE_MARKETPLACE"
    }
}

extension Amazon.Ads.Sponsored.Brands.Target {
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

extension Amazon.Ads.Sponsored.Brands.Target {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Brands.Target {
    public enum TargetLevel: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adGroup = "AD_GROUP"
    }
}

extension Amazon.Ads.Sponsored.Brands.Target {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyword
        case product
        case productCategory
        case theme
        case other(String)
    }
}

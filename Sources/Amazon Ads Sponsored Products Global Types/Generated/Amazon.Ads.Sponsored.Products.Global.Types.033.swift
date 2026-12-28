import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetCreate: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.Global.TargetCreate.AdProduct
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Products.Global.TargetCreate.MarketplaceScope
        public var marketplaces: [Amazon.Ads.Sponsored.Products.Global.TargetCreate.Marketplaces]
        public var negative: Bool
        public var state: Amazon.Ads.Sponsored.Products.Global.TargetCreate.State
        @Named("targetDetails")
        public var targetDetails: Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails
        @Named("targetType")
        public var targetType: Amazon.Ads.Sponsored.Products.Global.TargetCreate.TargetType
        @Named("adGroupId")
        public var adGroupId: String?
        public var bid: Amazon.Ads.Sponsored.Products.Global.CreateTargetBid?
        @Named("campaignId")
        public var campaignId: String?
        @Named("marketplaceConfigurations")
        public var marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceTargetConfigurations]?
        public var tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?

        public init(
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.TargetCreate.Marketplaces],
            negative: Bool,
            state: Amazon.Ads.Sponsored.Products.Global.TargetCreate.State,
            targetDetails: Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails,
            targetType: Amazon.Ads.Sponsored.Products.Global.TargetCreate.TargetType,
            adGroupId: String? = nil,
            bid: Amazon.Ads.Sponsored.Products.Global.CreateTargetBid? = nil,
            campaignId: String? = nil,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceTargetConfigurations]? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]? = nil
        ) {
            self.marketplaces = marketplaces
            self.negative = negative
            self.state = state
            self.targetDetails = targetDetails
            self.targetType = targetType
            self.adGroupId = adGroupId
            self.bid = bid
            self.campaignId = campaignId
            self.marketplaceConfigurations = marketplaceConfigurations
            self.tags = tags
            self.adProduct = .sponsoredProducts
            self.marketplaceScope = .global
        }

        private init(
            adProduct: Amazon.Ads.Sponsored.Products.Global.TargetCreate.AdProduct,
            marketplaceScope: Amazon.Ads.Sponsored.Products.Global.TargetCreate.MarketplaceScope,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.TargetCreate.Marketplaces],
            negative: Bool,
            state: Amazon.Ads.Sponsored.Products.Global.TargetCreate.State,
            targetDetails: Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails,
            targetType: Amazon.Ads.Sponsored.Products.Global.TargetCreate.TargetType,
            adGroupId: String?,
            bid: Amazon.Ads.Sponsored.Products.Global.CreateTargetBid?,
            campaignId: String?,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceTargetConfigurations]?,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?
        ) {
            self.adProduct = adProduct
            self.marketplaceScope = marketplaceScope
            self.marketplaces = marketplaces
            self.negative = negative
            self.state = state
            self.targetDetails = targetDetails
            self.targetType = targetType
            self.adGroupId = adGroupId
            self.bid = bid
            self.campaignId = campaignId
            self.marketplaceConfigurations = marketplaceConfigurations
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetCreate.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetCreate.Marketplaces {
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

extension Amazon.Ads.Sponsored.Products.Global.TargetCreate.State {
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

extension Amazon.Ads.Sponsored.Products.Global.TargetCreate.TargetType {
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

extension Amazon.Ads.Sponsored.Products.Global.TargetCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetCreate {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case global = "GLOBAL"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetCreate {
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

extension Amazon.Ads.Sponsored.Products.Global.TargetCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetCreate {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyword
        case product
        case productCategory
        case theme
        case other(String)
    }
}

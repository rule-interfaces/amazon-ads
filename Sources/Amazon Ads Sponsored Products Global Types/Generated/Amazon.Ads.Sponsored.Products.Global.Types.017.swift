import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdCreate: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.Global.AdCreate.AdProduct
        @Named("adType")
        public let adType: Amazon.Ads.Sponsored.Products.Global.AdCreate.AdType
        public var creative: Amazon.Ads.Sponsored.Products.Global.AdCreate.Creative
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Products.Global.AdCreate.MarketplaceScope
        public var marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdCreate.Marketplaces]
        public var state: Amazon.Ads.Sponsored.Products.Global.AdCreate.State
        @Named("marketplaceConfigurations")
        public var marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdConfigurations]?
        public var tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?

        public init(
            adGroupId: String,
            creative: Amazon.Ads.Sponsored.Products.Global.AdCreate.Creative,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdCreate.Marketplaces],
            state: Amazon.Ads.Sponsored.Products.Global.AdCreate.State,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdConfigurations]? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]? = nil
        ) {
            self.adGroupId = adGroupId
            self.creative = creative
            self.marketplaces = marketplaces
            self.state = state
            self.marketplaceConfigurations = marketplaceConfigurations
            self.tags = tags
            self.adProduct = .sponsoredProducts
            self.adType = .productAd
            self.marketplaceScope = .global
        }

        private init(
            adGroupId: String,
            adProduct: Amazon.Ads.Sponsored.Products.Global.AdCreate.AdProduct,
            adType: Amazon.Ads.Sponsored.Products.Global.AdCreate.AdType,
            creative: Amazon.Ads.Sponsored.Products.Global.AdCreate.Creative,
            marketplaceScope: Amazon.Ads.Sponsored.Products.Global.AdCreate.MarketplaceScope,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdCreate.Marketplaces],
            state: Amazon.Ads.Sponsored.Products.Global.AdCreate.State,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdConfigurations]?,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?
        ) {
            self.adGroupId = adGroupId
            self.adProduct = adProduct
            self.adType = adType
            self.creative = creative
            self.marketplaceScope = marketplaceScope
            self.marketplaces = marketplaces
            self.state = state
            self.marketplaceConfigurations = marketplaceConfigurations
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.AdCreate.AdType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.AdCreate.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.AdCreate.Marketplaces {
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

extension Amazon.Ads.Sponsored.Products.Global.AdCreate.State {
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

extension Amazon.Ads.Sponsored.Products.Global.AdCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdCreate {
    public enum AdType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAd = "PRODUCT_AD"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdCreate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creative: Hashable, Sendable, JSON.Coded {
        @Named("productCreative")
        public var productCreative: Amazon.Ads.Sponsored.Products.Global.CreateProductCreative

        public init(productCreative: Amazon.Ads.Sponsored.Products.Global.CreateProductCreative) {
            self.productCreative = productCreative
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdCreate {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case global = "GLOBAL"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdCreate {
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

extension Amazon.Ads.Sponsored.Products.Global.AdCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

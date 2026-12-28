import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupCreate: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.AdProduct
        public var bid: Amazon.Ads.Sponsored.Products.Global.CreateAdGroupBid
        @Named("campaignId")
        public var campaignId: String
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.MarketplaceScope
        public var marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.Marketplaces]
        public var name: String
        public var state: Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.State
        @Named("adSettings")
        public var adSettings: Amazon.Ads.Sponsored.Products.Global.CreateAdSettings?
        @Named("marketplaceConfigurations")
        public var marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdGroupConfigurations]?
        public var tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?

        public init(
            bid: Amazon.Ads.Sponsored.Products.Global.CreateAdGroupBid,
            campaignId: String,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.Marketplaces],
            name: String,
            state: Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.State,
            adSettings: Amazon.Ads.Sponsored.Products.Global.CreateAdSettings? = nil,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdGroupConfigurations]? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]? = nil
        ) {
            self.bid = bid
            self.campaignId = campaignId
            self.marketplaces = marketplaces
            self.name = name
            self.state = state
            self.adSettings = adSettings
            self.marketplaceConfigurations = marketplaceConfigurations
            self.tags = tags
            self.adProduct = .sponsoredProducts
            self.marketplaceScope = .global
        }

        private init(
            adProduct: Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.AdProduct,
            bid: Amazon.Ads.Sponsored.Products.Global.CreateAdGroupBid,
            campaignId: String,
            marketplaceScope: Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.MarketplaceScope,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.Marketplaces],
            name: String,
            state: Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.State,
            adSettings: Amazon.Ads.Sponsored.Products.Global.CreateAdSettings?,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdGroupConfigurations]?,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?
        ) {
            self.adProduct = adProduct
            self.bid = bid
            self.campaignId = campaignId
            self.marketplaceScope = marketplaceScope
            self.marketplaces = marketplaces
            self.name = name
            self.state = state
            self.adSettings = adSettings
            self.marketplaceConfigurations = marketplaceConfigurations
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.Marketplaces {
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

extension Amazon.Ads.Sponsored.Products.Global.AdGroupCreate.State {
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

extension Amazon.Ads.Sponsored.Products.Global.AdGroupCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdGroupCreate {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case global = "GLOBAL"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdGroupCreate {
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

extension Amazon.Ads.Sponsored.Products.Global.AdGroupCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

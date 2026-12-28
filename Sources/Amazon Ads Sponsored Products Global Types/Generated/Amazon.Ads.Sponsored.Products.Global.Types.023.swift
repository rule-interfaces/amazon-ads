import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdUpdate: Hashable, Sendable, JSON.Coded {
        @Named("adId")
        public var adId: String
        @Named("marketplaceConfigurations")
        public var marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdConfigurations]?
        public var marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdUpdate.Marketplaces]?
        public var state: Amazon.Ads.Sponsored.Products.Global.AdUpdate.State?
        public var tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?

        public init(
            adId: String,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdConfigurations]? = nil,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdUpdate.Marketplaces]? = nil,
            state: Amazon.Ads.Sponsored.Products.Global.AdUpdate.State? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]? = nil
        ) {
            self.adId = adId
            self.marketplaceConfigurations = marketplaceConfigurations
            self.marketplaces = marketplaces
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdUpdate.Marketplaces {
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

extension Amazon.Ads.Sponsored.Products.Global.AdUpdate.State {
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

extension Amazon.Ads.Sponsored.Products.Global.AdUpdate {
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

extension Amazon.Ads.Sponsored.Products.Global.AdUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

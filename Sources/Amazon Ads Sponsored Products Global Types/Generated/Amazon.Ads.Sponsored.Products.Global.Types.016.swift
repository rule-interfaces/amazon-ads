import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupUpdate: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("adSettings")
        public var adSettings: Amazon.Ads.Sponsored.Products.Global.UpdateAdSettings?
        public var bid: Amazon.Ads.Sponsored.Products.Global.UpdateAdGroupBid?
        @Named("marketplaceConfigurations")
        public var marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdGroupConfigurations]?
        public var marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdGroupUpdate.Marketplaces]?
        public var name: String?
        public var state: Amazon.Ads.Sponsored.Products.Global.AdGroupUpdate.State?
        public var tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?

        public init(
            adGroupId: String,
            adSettings: Amazon.Ads.Sponsored.Products.Global.UpdateAdSettings? = nil,
            bid: Amazon.Ads.Sponsored.Products.Global.UpdateAdGroupBid? = nil,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdGroupConfigurations]? = nil,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdGroupUpdate.Marketplaces]? = nil,
            name: String? = nil,
            state: Amazon.Ads.Sponsored.Products.Global.AdGroupUpdate.State? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]? = nil
        ) {
            self.adGroupId = adGroupId
            self.adSettings = adSettings
            self.bid = bid
            self.marketplaceConfigurations = marketplaceConfigurations
            self.marketplaces = marketplaces
            self.name = name
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdGroupUpdate.Marketplaces {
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

extension Amazon.Ads.Sponsored.Products.Global.AdGroupUpdate.State {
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

extension Amazon.Ads.Sponsored.Products.Global.AdGroupUpdate {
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

extension Amazon.Ads.Sponsored.Products.Global.AdGroupUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

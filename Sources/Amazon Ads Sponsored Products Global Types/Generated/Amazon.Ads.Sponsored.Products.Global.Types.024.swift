public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignCreate: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.Global.CampaignCreate.AdProduct
        @Named("autoCreationSettings")
        public var autoCreationSettings: Amazon.Ads.Sponsored.Products.Global.CreateAutoCreationSettings
        public var budgets: [Amazon.Ads.Sponsored.Products.Global.CreateBudget]
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Products.Global.CampaignCreate.MarketplaceScope
        public var name: String
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: Amazon.Ads.Sponsored.Products.Global.CampaignCreate.State
        public var countries: [Amazon.Ads.Sponsored.Products.Global.CampaignCreate.Countries]?
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("marketplaceConfigurations")
        public var marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceCampaignConfigurations]?
        public var marketplaces: [Amazon.Ads.Sponsored.Products.Global.CampaignCreate.Marketplaces]?
        public var optimizations: Amazon.Ads.Sponsored.Products.Global.CreateCampaignOptimizations?
        @Named("portfolioId")
        public var portfolioId: String?
        @Named("siteRestrictions")
        public var siteRestrictions: [Amazon.Ads.Sponsored.Products.Global.CampaignCreate.SiteRestrictions]?
        public var tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?

        public init(
            autoCreationSettings: Amazon.Ads.Sponsored.Products.Global.CreateAutoCreationSettings,
            budgets: [Amazon.Ads.Sponsored.Products.Global.CreateBudget],
            name: String,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Amazon.Ads.Sponsored.Products.Global.CampaignCreate.State,
            countries: [Amazon.Ads.Sponsored.Products.Global.CampaignCreate.Countries]? = nil,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceCampaignConfigurations]? = nil,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.CampaignCreate.Marketplaces]? = nil,
            optimizations: Amazon.Ads.Sponsored.Products.Global.CreateCampaignOptimizations? = nil,
            portfolioId: String? = nil,
            siteRestrictions: [Amazon.Ads.Sponsored.Products.Global.CampaignCreate.SiteRestrictions]? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]? = nil
        ) {
            self.autoCreationSettings = autoCreationSettings
            self.budgets = budgets
            self.name = name
            self.startDateTime = startDateTime
            self.state = state
            self.countries = countries
            self.endDateTime = endDateTime
            self.marketplaceConfigurations = marketplaceConfigurations
            self.marketplaces = marketplaces
            self.optimizations = optimizations
            self.portfolioId = portfolioId
            self.siteRestrictions = siteRestrictions
            self.tags = tags
            self.adProduct = .sponsoredProducts
            self.marketplaceScope = .global
        }

        private init(
            adProduct: Amazon.Ads.Sponsored.Products.Global.CampaignCreate.AdProduct,
            autoCreationSettings: Amazon.Ads.Sponsored.Products.Global.CreateAutoCreationSettings,
            budgets: [Amazon.Ads.Sponsored.Products.Global.CreateBudget],
            marketplaceScope: Amazon.Ads.Sponsored.Products.Global.CampaignCreate.MarketplaceScope,
            name: String,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Amazon.Ads.Sponsored.Products.Global.CampaignCreate.State,
            countries: [Amazon.Ads.Sponsored.Products.Global.CampaignCreate.Countries]?,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceCampaignConfigurations]?,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.CampaignCreate.Marketplaces]?,
            optimizations: Amazon.Ads.Sponsored.Products.Global.CreateCampaignOptimizations?,
            portfolioId: String?,
            siteRestrictions: [Amazon.Ads.Sponsored.Products.Global.CampaignCreate.SiteRestrictions]?,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?
        ) {
            self.adProduct = adProduct
            self.autoCreationSettings = autoCreationSettings
            self.budgets = budgets
            self.marketplaceScope = marketplaceScope
            self.name = name
            self.startDateTime = startDateTime
            self.state = state
            self.countries = countries
            self.endDateTime = endDateTime
            self.marketplaceConfigurations = marketplaceConfigurations
            self.marketplaces = marketplaces
            self.optimizations = optimizations
            self.portfolioId = portfolioId
            self.siteRestrictions = siteRestrictions
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CampaignCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.CampaignCreate.Countries {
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
            case "MK": .mk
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
        case .mk: "MK"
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

extension Amazon.Ads.Sponsored.Products.Global.CampaignCreate.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.CampaignCreate.Marketplaces {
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

extension Amazon.Ads.Sponsored.Products.Global.CampaignCreate.SiteRestrictions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON_BUSINESS": .amazonBusiness
            case "AMAZON_HAUL": .amazonHaul
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazonBusiness: "AMAZON_BUSINESS"
        case .amazonHaul: "AMAZON_HAUL"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CampaignCreate.State {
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

extension Amazon.Ads.Sponsored.Products.Global.CampaignCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CampaignCreate {
    public enum Countries: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case mk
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

extension Amazon.Ads.Sponsored.Products.Global.CampaignCreate {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case global = "GLOBAL"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CampaignCreate {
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

extension Amazon.Ads.Sponsored.Products.Global.CampaignCreate {
    public enum SiteRestrictions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonBusiness
        case amazonHaul
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CampaignCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

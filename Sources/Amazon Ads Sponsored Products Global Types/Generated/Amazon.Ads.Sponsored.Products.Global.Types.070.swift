public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Campaign: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.Global.Campaign.AdProduct
        @Named("autoCreationSettings")
        public var autoCreationSettings: Amazon.Ads.Sponsored.Products.Global.AutoCreationSettings
        public var budgets: [Amazon.Ads.Sponsored.Products.Global.Budget]
        @Named("campaignId")
        public var campaignId: String
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Products.Global.Campaign.MarketplaceScope
        public var name: String
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: Amazon.Ads.Sponsored.Products.Global.Campaign.State
        @Named("autoScaleGlobalCampaign")
        public var autoScaleGlobalCampaign: Amazon.Ads.Sponsored.Products.Global.Campaign.AutoScaleGlobalCampaign?
        public var countries: [Amazon.Ads.Sponsored.Products.Global.Campaign.Countries]?
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("marketplaceConfigurations")
        public var marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.MarketplaceCampaignConfigurations]?
        public var marketplaces: [Amazon.Ads.Sponsored.Products.Global.Campaign.Marketplaces]?
        public var optimizations: Amazon.Ads.Sponsored.Products.Global.CampaignOptimizations?
        @Named("portfolioId")
        public var portfolioId: String?
        @Named("siteRestrictions")
        public var siteRestrictions: [Amazon.Ads.Sponsored.Products.Global.Campaign.SiteRestrictions]?
        public var status: Amazon.Ads.Sponsored.Products.Global.Status?
        public var tags: [Amazon.Ads.Sponsored.Products.Global.Tag]?

        public init(
            autoCreationSettings: Amazon.Ads.Sponsored.Products.Global.AutoCreationSettings,
            budgets: [Amazon.Ads.Sponsored.Products.Global.Budget],
            campaignId: String,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Amazon.Ads.Sponsored.Products.Global.Campaign.State,
            autoScaleGlobalCampaign: Amazon.Ads.Sponsored.Products.Global.Campaign.AutoScaleGlobalCampaign? = nil,
            countries: [Amazon.Ads.Sponsored.Products.Global.Campaign.Countries]? = nil,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.MarketplaceCampaignConfigurations]? = nil,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.Campaign.Marketplaces]? = nil,
            optimizations: Amazon.Ads.Sponsored.Products.Global.CampaignOptimizations? = nil,
            portfolioId: String? = nil,
            siteRestrictions: [Amazon.Ads.Sponsored.Products.Global.Campaign.SiteRestrictions]? = nil,
            status: Amazon.Ads.Sponsored.Products.Global.Status? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Global.Tag]? = nil
        ) {
            self.autoCreationSettings = autoCreationSettings
            self.budgets = budgets
            self.campaignId = campaignId
            self.creationDateTime = creationDateTime
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.name = name
            self.startDateTime = startDateTime
            self.state = state
            self.autoScaleGlobalCampaign = autoScaleGlobalCampaign
            self.countries = countries
            self.endDateTime = endDateTime
            self.marketplaceConfigurations = marketplaceConfigurations
            self.marketplaces = marketplaces
            self.optimizations = optimizations
            self.portfolioId = portfolioId
            self.siteRestrictions = siteRestrictions
            self.status = status
            self.tags = tags
            self.adProduct = .sponsoredProducts
            self.marketplaceScope = .global
        }

        private init(
            adProduct: Amazon.Ads.Sponsored.Products.Global.Campaign.AdProduct,
            autoCreationSettings: Amazon.Ads.Sponsored.Products.Global.AutoCreationSettings,
            budgets: [Amazon.Ads.Sponsored.Products.Global.Budget],
            campaignId: String,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceScope: Amazon.Ads.Sponsored.Products.Global.Campaign.MarketplaceScope,
            name: String,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Amazon.Ads.Sponsored.Products.Global.Campaign.State,
            autoScaleGlobalCampaign: Amazon.Ads.Sponsored.Products.Global.Campaign.AutoScaleGlobalCampaign?,
            countries: [Amazon.Ads.Sponsored.Products.Global.Campaign.Countries]?,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.MarketplaceCampaignConfigurations]?,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.Campaign.Marketplaces]?,
            optimizations: Amazon.Ads.Sponsored.Products.Global.CampaignOptimizations?,
            portfolioId: String?,
            siteRestrictions: [Amazon.Ads.Sponsored.Products.Global.Campaign.SiteRestrictions]?,
            status: Amazon.Ads.Sponsored.Products.Global.Status?,
            tags: [Amazon.Ads.Sponsored.Products.Global.Tag]?
        ) {
            self.adProduct = adProduct
            self.autoCreationSettings = autoCreationSettings
            self.budgets = budgets
            self.campaignId = campaignId
            self.creationDateTime = creationDateTime
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaceScope = marketplaceScope
            self.name = name
            self.startDateTime = startDateTime
            self.state = state
            self.autoScaleGlobalCampaign = autoScaleGlobalCampaign
            self.countries = countries
            self.endDateTime = endDateTime
            self.marketplaceConfigurations = marketplaceConfigurations
            self.marketplaces = marketplaces
            self.optimizations = optimizations
            self.portfolioId = portfolioId
            self.siteRestrictions = siteRestrictions
            self.status = status
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Campaign.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.Campaign.AutoScaleGlobalCampaign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Campaign.Countries {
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

extension Amazon.Ads.Sponsored.Products.Global.Campaign.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.Campaign.Marketplaces {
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

extension Amazon.Ads.Sponsored.Products.Global.Campaign.SiteRestrictions {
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

extension Amazon.Ads.Sponsored.Products.Global.Campaign.State {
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

extension Amazon.Ads.Sponsored.Products.Global.Campaign {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Campaign {
    public enum AutoScaleGlobalCampaign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Campaign {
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

extension Amazon.Ads.Sponsored.Products.Global.Campaign {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case global = "GLOBAL"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Campaign {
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

extension Amazon.Ads.Sponsored.Products.Global.Campaign {
    public enum SiteRestrictions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonBusiness
        case amazonHaul
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Campaign {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

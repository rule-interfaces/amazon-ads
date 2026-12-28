public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignUpdate: Hashable, Sendable, JSON.Coded {
        @Named("campaignId")
        public var campaignId: String
        public var budgets: [Amazon.Ads.Sponsored.Products.Global.CreateBudget]?
        public var countries: [Amazon.Ads.Sponsored.Products.Global.CampaignUpdate.Countries]?
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("marketplaceConfigurations")
        public var marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceCampaignConfigurations]?
        public var marketplaces: [Amazon.Ads.Sponsored.Products.Global.CampaignUpdate.Marketplaces]?
        public var name: String?
        public var optimizations: Amazon.Ads.Sponsored.Products.Global.UpdateCampaignOptimizations?
        @Named("portfolioId")
        public var portfolioId: String?
        @Named("siteRestrictions")
        public var siteRestrictions: [Amazon.Ads.Sponsored.Products.Global.CampaignUpdate.SiteRestrictions]?
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Amazon.Ads.Sponsored.Products.Global.CampaignUpdate.State?
        public var tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?

        public init(
            campaignId: String,
            budgets: [Amazon.Ads.Sponsored.Products.Global.CreateBudget]? = nil,
            countries: [Amazon.Ads.Sponsored.Products.Global.CampaignUpdate.Countries]? = nil,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            marketplaceConfigurations: [Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceCampaignConfigurations]? = nil,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.CampaignUpdate.Marketplaces]? = nil,
            name: String? = nil,
            optimizations: Amazon.Ads.Sponsored.Products.Global.UpdateCampaignOptimizations? = nil,
            portfolioId: String? = nil,
            siteRestrictions: [Amazon.Ads.Sponsored.Products.Global.CampaignUpdate.SiteRestrictions]? = nil,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Amazon.Ads.Sponsored.Products.Global.CampaignUpdate.State? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]? = nil
        ) {
            self.campaignId = campaignId
            self.budgets = budgets
            self.countries = countries
            self.endDateTime = endDateTime
            self.marketplaceConfigurations = marketplaceConfigurations
            self.marketplaces = marketplaces
            self.name = name
            self.optimizations = optimizations
            self.portfolioId = portfolioId
            self.siteRestrictions = siteRestrictions
            self.startDateTime = startDateTime
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CampaignUpdate.Countries {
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

extension Amazon.Ads.Sponsored.Products.Global.CampaignUpdate.Marketplaces {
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

extension Amazon.Ads.Sponsored.Products.Global.CampaignUpdate.SiteRestrictions {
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

extension Amazon.Ads.Sponsored.Products.Global.CampaignUpdate.State {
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

extension Amazon.Ads.Sponsored.Products.Global.CampaignUpdate {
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

extension Amazon.Ads.Sponsored.Products.Global.CampaignUpdate {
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

extension Amazon.Ads.Sponsored.Products.Global.CampaignUpdate {
    public enum SiteRestrictions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonBusiness
        case amazonHaul
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CampaignUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

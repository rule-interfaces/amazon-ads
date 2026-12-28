public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Campaign: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.Campaign.AdProduct
        @Named("autoCreationSettings")
        public var autoCreationSettings: Amazon.Ads.Sponsored.Products.AutoCreationSettings
        public var budgets: [Amazon.Ads.Sponsored.Products.Budget]
        @Named("campaignId")
        public var campaignId: String
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Products.Campaign.MarketplaceScope
        public var name: String
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: Amazon.Ads.Sponsored.Products.Campaign.State
        @Named("autoScaleGlobalCampaign")
        public var autoScaleGlobalCampaign: Amazon.Ads.Sponsored.Products.Campaign.AutoScaleGlobalCampaign?
        public var countries: [Amazon.Ads.Sponsored.Products.Campaign.Countries]?
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("globalCampaignId")
        public var globalCampaignId: String?
        public var marketplaces: [Amazon.Ads.Sponsored.Products.Campaign.Marketplaces]?
        public var optimizations: Amazon.Ads.Sponsored.Products.CampaignOptimizations?
        @Named("portfolioId")
        public var portfolioId: String?
        @Named("siteRestrictions")
        public var siteRestrictions: [Amazon.Ads.Sponsored.Products.Campaign.SiteRestrictions]?
        public var status: Amazon.Ads.Sponsored.Products.Status?
        public var tags: [Amazon.Ads.Sponsored.Products.Tag]?

        public init(
            autoCreationSettings: Amazon.Ads.Sponsored.Products.AutoCreationSettings,
            budgets: [Amazon.Ads.Sponsored.Products.Budget],
            campaignId: String,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Amazon.Ads.Sponsored.Products.Campaign.State,
            autoScaleGlobalCampaign: Amazon.Ads.Sponsored.Products.Campaign.AutoScaleGlobalCampaign? = nil,
            countries: [Amazon.Ads.Sponsored.Products.Campaign.Countries]? = nil,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            globalCampaignId: String? = nil,
            marketplaces: [Amazon.Ads.Sponsored.Products.Campaign.Marketplaces]? = nil,
            optimizations: Amazon.Ads.Sponsored.Products.CampaignOptimizations? = nil,
            portfolioId: String? = nil,
            siteRestrictions: [Amazon.Ads.Sponsored.Products.Campaign.SiteRestrictions]? = nil,
            status: Amazon.Ads.Sponsored.Products.Status? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Tag]? = nil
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
            self.globalCampaignId = globalCampaignId
            self.marketplaces = marketplaces
            self.optimizations = optimizations
            self.portfolioId = portfolioId
            self.siteRestrictions = siteRestrictions
            self.status = status
            self.tags = tags
            self.adProduct = .sponsoredProducts
            self.marketplaceScope = .singleMarketplace
        }

        private init(
            adProduct: Amazon.Ads.Sponsored.Products.Campaign.AdProduct,
            autoCreationSettings: Amazon.Ads.Sponsored.Products.AutoCreationSettings,
            budgets: [Amazon.Ads.Sponsored.Products.Budget],
            campaignId: String,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceScope: Amazon.Ads.Sponsored.Products.Campaign.MarketplaceScope,
            name: String,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Amazon.Ads.Sponsored.Products.Campaign.State,
            autoScaleGlobalCampaign: Amazon.Ads.Sponsored.Products.Campaign.AutoScaleGlobalCampaign?,
            countries: [Amazon.Ads.Sponsored.Products.Campaign.Countries]?,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            globalCampaignId: String?,
            marketplaces: [Amazon.Ads.Sponsored.Products.Campaign.Marketplaces]?,
            optimizations: Amazon.Ads.Sponsored.Products.CampaignOptimizations?,
            portfolioId: String?,
            siteRestrictions: [Amazon.Ads.Sponsored.Products.Campaign.SiteRestrictions]?,
            status: Amazon.Ads.Sponsored.Products.Status?,
            tags: [Amazon.Ads.Sponsored.Products.Tag]?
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
            self.globalCampaignId = globalCampaignId
            self.marketplaces = marketplaces
            self.optimizations = optimizations
            self.portfolioId = portfolioId
            self.siteRestrictions = siteRestrictions
            self.status = status
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Campaign.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Campaign.AutoScaleGlobalCampaign {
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

extension Amazon.Ads.Sponsored.Products.Campaign.Countries {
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

extension Amazon.Ads.Sponsored.Products.Campaign.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Campaign.Marketplaces {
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

extension Amazon.Ads.Sponsored.Products.Campaign.SiteRestrictions {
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

extension Amazon.Ads.Sponsored.Products.Campaign.State {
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

extension Amazon.Ads.Sponsored.Products.Campaign {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.Campaign {
    public enum AutoScaleGlobalCampaign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Campaign {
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

extension Amazon.Ads.Sponsored.Products.Campaign {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case singleMarketplace = "SINGLE_MARKETPLACE"
    }
}

extension Amazon.Ads.Sponsored.Products.Campaign {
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

extension Amazon.Ads.Sponsored.Products.Campaign {
    public enum SiteRestrictions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonBusiness
        case amazonHaul
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Campaign {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

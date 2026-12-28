public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Campaign: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Brands.Campaign.AdProduct
        public var budgets: [Amazon.Ads.Sponsored.Brands.Budget]
        @Named("campaignId")
        public var campaignId: String
        @Named("costType")
        public var costType: Amazon.Ads.Sponsored.Brands.Campaign.CostType
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("isMultiAdGroupsEnabled")
        public var isMultiAdGroupsEnabled: Bool
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Brands.Campaign.MarketplaceScope
        public var name: String
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: Amazon.Ads.Sponsored.Brands.Campaign.State
        @Named("autoCreationSettings")
        public var autoCreationSettings: Amazon.Ads.Sponsored.Brands.AutoCreationSettings?
        @Named("brandId")
        public var brandId: String?
        public var countries: [Amazon.Ads.Sponsored.Brands.Campaign.Countries]?
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var marketplaces: [Amazon.Ads.Sponsored.Brands.Campaign.Marketplaces]?
        public var optimizations: Amazon.Ads.Sponsored.Brands.CampaignOptimizations?
        @Named("portfolioId")
        public var portfolioId: String?
        @Named("salesChannel")
        public var salesChannel: Amazon.Ads.Sponsored.Brands.Campaign.SalesChannel?
        @Named("siteRestrictions")
        public var siteRestrictions: [String]?
        public var status: Amazon.Ads.Sponsored.Brands.Status?
        public var tags: [Amazon.Ads.Sponsored.Brands.Tag]?
        @Named("targetedPGDealId")
        public var targetedPgDealId: String?

        public init(
            budgets: [Amazon.Ads.Sponsored.Brands.Budget],
            campaignId: String,
            costType: Amazon.Ads.Sponsored.Brands.Campaign.CostType,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isMultiAdGroupsEnabled: Bool,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Amazon.Ads.Sponsored.Brands.Campaign.State,
            autoCreationSettings: Amazon.Ads.Sponsored.Brands.AutoCreationSettings? = nil,
            brandId: String? = nil,
            countries: [Amazon.Ads.Sponsored.Brands.Campaign.Countries]? = nil,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            marketplaces: [Amazon.Ads.Sponsored.Brands.Campaign.Marketplaces]? = nil,
            optimizations: Amazon.Ads.Sponsored.Brands.CampaignOptimizations? = nil,
            portfolioId: String? = nil,
            salesChannel: Amazon.Ads.Sponsored.Brands.Campaign.SalesChannel? = nil,
            siteRestrictions: [String]? = nil,
            status: Amazon.Ads.Sponsored.Brands.Status? = nil,
            tags: [Amazon.Ads.Sponsored.Brands.Tag]? = nil,
            targetedPgDealId: String? = nil
        ) {
            self.budgets = budgets
            self.campaignId = campaignId
            self.costType = costType
            self.creationDateTime = creationDateTime
            self.isMultiAdGroupsEnabled = isMultiAdGroupsEnabled
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.name = name
            self.startDateTime = startDateTime
            self.state = state
            self.autoCreationSettings = autoCreationSettings
            self.brandId = brandId
            self.countries = countries
            self.endDateTime = endDateTime
            self.marketplaces = marketplaces
            self.optimizations = optimizations
            self.portfolioId = portfolioId
            self.salesChannel = salesChannel
            self.siteRestrictions = siteRestrictions
            self.status = status
            self.tags = tags
            self.targetedPgDealId = targetedPgDealId
            self.adProduct = .sponsoredBrands
            self.marketplaceScope = .singleMarketplace
        }

        private init(
            adProduct: Amazon.Ads.Sponsored.Brands.Campaign.AdProduct,
            budgets: [Amazon.Ads.Sponsored.Brands.Budget],
            campaignId: String,
            costType: Amazon.Ads.Sponsored.Brands.Campaign.CostType,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isMultiAdGroupsEnabled: Bool,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceScope: Amazon.Ads.Sponsored.Brands.Campaign.MarketplaceScope,
            name: String,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Amazon.Ads.Sponsored.Brands.Campaign.State,
            autoCreationSettings: Amazon.Ads.Sponsored.Brands.AutoCreationSettings?,
            brandId: String?,
            countries: [Amazon.Ads.Sponsored.Brands.Campaign.Countries]?,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            marketplaces: [Amazon.Ads.Sponsored.Brands.Campaign.Marketplaces]?,
            optimizations: Amazon.Ads.Sponsored.Brands.CampaignOptimizations?,
            portfolioId: String?,
            salesChannel: Amazon.Ads.Sponsored.Brands.Campaign.SalesChannel?,
            siteRestrictions: [String]?,
            status: Amazon.Ads.Sponsored.Brands.Status?,
            tags: [Amazon.Ads.Sponsored.Brands.Tag]?,
            targetedPgDealId: String?
        ) {
            self.adProduct = adProduct
            self.budgets = budgets
            self.campaignId = campaignId
            self.costType = costType
            self.creationDateTime = creationDateTime
            self.isMultiAdGroupsEnabled = isMultiAdGroupsEnabled
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaceScope = marketplaceScope
            self.name = name
            self.startDateTime = startDateTime
            self.state = state
            self.autoCreationSettings = autoCreationSettings
            self.brandId = brandId
            self.countries = countries
            self.endDateTime = endDateTime
            self.marketplaces = marketplaces
            self.optimizations = optimizations
            self.portfolioId = portfolioId
            self.salesChannel = salesChannel
            self.siteRestrictions = siteRestrictions
            self.status = status
            self.tags = tags
            self.targetedPgDealId = targetedPgDealId
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.Campaign.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.Campaign.CostType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CPC": .cpc
            case "CPM": .cpm
            case "FIXED_PRICE": .fixedPrice
            case "VCPM": .vcpm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cpc: "CPC"
        case .cpm: "CPM"
        case .fixedPrice: "FIXED_PRICE"
        case .vcpm: "VCPM"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.Campaign.Countries {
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

extension Amazon.Ads.Sponsored.Brands.Campaign.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.Campaign.Marketplaces {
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

extension Amazon.Ads.Sponsored.Brands.Campaign.SalesChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON": .amazon
            case "OFF_AMAZON": .offAmazon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazon: "AMAZON"
        case .offAmazon: "OFF_AMAZON"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.Campaign.State {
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

extension Amazon.Ads.Sponsored.Brands.Campaign {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredBrands = "SPONSORED_BRANDS"
    }
}

extension Amazon.Ads.Sponsored.Brands.Campaign {
    public enum CostType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpc
        case cpm
        case fixedPrice
        case vcpm
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Brands.Campaign {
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

extension Amazon.Ads.Sponsored.Brands.Campaign {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case singleMarketplace = "SINGLE_MARKETPLACE"
    }
}

extension Amazon.Ads.Sponsored.Brands.Campaign {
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

extension Amazon.Ads.Sponsored.Brands.Campaign {
    public enum SalesChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case offAmazon
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Brands.Campaign {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

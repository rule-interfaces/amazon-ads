public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ad: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("adId")
        public var adId: String
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Brands.Ad.AdProduct
        @Named("adType")
        public let adType: Amazon.Ads.Sponsored.Brands.Ad.AdType
        @Named("campaignId")
        public var campaignId: String
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var creative: Amazon.Ads.Sponsored.Brands.Ad.Creative
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Brands.Ad.MarketplaceScope
        public var marketplaces: [Amazon.Ads.Sponsored.Brands.Ad.Marketplaces]
        public var name: String
        public var state: Amazon.Ads.Sponsored.Brands.Ad.State
        @Named("activeCreative")
        public var activeCreative: Amazon.Ads.Sponsored.Brands.Ad.ActiveCreative?
        public var status: Amazon.Ads.Sponsored.Brands.Status?
        public var tags: [Amazon.Ads.Sponsored.Brands.Tag]?

        @inline(never)
        public init(
            adGroupId: String,
            adId: String,
            campaignId: String,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            creative: Amazon.Ads.Sponsored.Brands.Ad.Creative,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaces: [Amazon.Ads.Sponsored.Brands.Ad.Marketplaces],
            name: String,
            state: Amazon.Ads.Sponsored.Brands.Ad.State,
            activeCreative: Amazon.Ads.Sponsored.Brands.Ad.ActiveCreative? = nil,
            status: Amazon.Ads.Sponsored.Brands.Status? = nil,
            tags: [Amazon.Ads.Sponsored.Brands.Tag]? = nil
        ) {
            self.adGroupId = adGroupId
            self.adId = adId
            self.campaignId = campaignId
            self.creationDateTime = creationDateTime
            self.creative = creative
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaces = marketplaces
            self.name = name
            self.state = state
            self.activeCreative = activeCreative
            self.status = status
            self.tags = tags
            self.adProduct = .sponsoredBrands
            self.adType = .component
            self.marketplaceScope = .singleMarketplace
        }

        private init(
            adGroupId: String,
            adId: String,
            adProduct: Amazon.Ads.Sponsored.Brands.Ad.AdProduct,
            adType: Amazon.Ads.Sponsored.Brands.Ad.AdType,
            campaignId: String,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            creative: Amazon.Ads.Sponsored.Brands.Ad.Creative,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceScope: Amazon.Ads.Sponsored.Brands.Ad.MarketplaceScope,
            marketplaces: [Amazon.Ads.Sponsored.Brands.Ad.Marketplaces],
            name: String,
            state: Amazon.Ads.Sponsored.Brands.Ad.State,
            activeCreative: Amazon.Ads.Sponsored.Brands.Ad.ActiveCreative?,
            status: Amazon.Ads.Sponsored.Brands.Status?,
            tags: [Amazon.Ads.Sponsored.Brands.Tag]?
        ) {
            self.adGroupId = adGroupId
            self.adId = adId
            self.adProduct = adProduct
            self.adType = adType
            self.campaignId = campaignId
            self.creationDateTime = creationDateTime
            self.creative = creative
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaceScope = marketplaceScope
            self.marketplaces = marketplaces
            self.name = name
            self.state = state
            self.activeCreative = activeCreative
            self.status = status
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.Ad.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.Ad.AdType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.Ad.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.Ad.Marketplaces {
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

extension Amazon.Ads.Sponsored.Brands.Ad.State {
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

extension Amazon.Ads.Sponsored.Brands.Ad {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActiveCreative: Hashable, Sendable, JSON.Coded {
        @Named("componentCreative")
        public var componentCreative: Amazon.Ads.Sponsored.Brands.ComponentCreative

        @inline(never)
        public init(componentCreative: Amazon.Ads.Sponsored.Brands.ComponentCreative) {
            self.componentCreative = componentCreative
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.Ad {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredBrands = "SPONSORED_BRANDS"
    }
}

extension Amazon.Ads.Sponsored.Brands.Ad {
    public enum AdType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case component = "COMPONENT"
    }
}

extension Amazon.Ads.Sponsored.Brands.Ad {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creative: Hashable, Sendable, JSON.Coded {
        @Named("componentCreative")
        public var componentCreative: Amazon.Ads.Sponsored.Brands.ComponentCreative

        @inline(never)
        public init(componentCreative: Amazon.Ads.Sponsored.Brands.ComponentCreative) {
            self.componentCreative = componentCreative
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.Ad {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case singleMarketplace = "SINGLE_MARKETPLACE"
    }
}

extension Amazon.Ads.Sponsored.Brands.Ad {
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

extension Amazon.Ads.Sponsored.Brands.Ad {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

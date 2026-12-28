public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdExtension: Hashable, Sendable, JSON.Coded {
        @Named("adExtensionId")
        public var adExtensionId: String
        @Named("adExtensionSettings")
        public var adExtensionSettings: Amazon.Ads.Sponsored.Products.AdExtensionSettings
        @Named("adExtensionType")
        public var adExtensionType: Amazon.Ads.Sponsored.Products.AdExtension.AdExtensionType
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.AdExtension.AdProduct
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Products.AdExtension.MarketplaceScope
        public var marketplaces: [Amazon.Ads.Sponsored.Products.AdExtension.Marketplaces]
        public var state: Amazon.Ads.Sponsored.Products.AdExtension.State
        @Named("adExtensionStatus")
        public var adExtensionStatus: String?
        @Named("adGroupId")
        public var adGroupId: String?
        @Named("adId")
        public var adId: String?
        public var status: Amazon.Ads.Sponsored.Products.Status?

        public init(
            adExtensionId: String,
            adExtensionSettings: Amazon.Ads.Sponsored.Products.AdExtensionSettings,
            adExtensionType: Amazon.Ads.Sponsored.Products.AdExtension.AdExtensionType,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaces: [Amazon.Ads.Sponsored.Products.AdExtension.Marketplaces],
            state: Amazon.Ads.Sponsored.Products.AdExtension.State,
            adExtensionStatus: String? = nil,
            adGroupId: String? = nil,
            adId: String? = nil,
            status: Amazon.Ads.Sponsored.Products.Status? = nil
        ) {
            self.adExtensionId = adExtensionId
            self.adExtensionSettings = adExtensionSettings
            self.adExtensionType = adExtensionType
            self.creationDateTime = creationDateTime
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaces = marketplaces
            self.state = state
            self.adExtensionStatus = adExtensionStatus
            self.adGroupId = adGroupId
            self.adId = adId
            self.status = status
            self.adProduct = .sponsoredProducts
            self.marketplaceScope = .singleMarketplace
        }

        private init(
            adExtensionId: String,
            adExtensionSettings: Amazon.Ads.Sponsored.Products.AdExtensionSettings,
            adExtensionType: Amazon.Ads.Sponsored.Products.AdExtension.AdExtensionType,
            adProduct: Amazon.Ads.Sponsored.Products.AdExtension.AdProduct,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceScope: Amazon.Ads.Sponsored.Products.AdExtension.MarketplaceScope,
            marketplaces: [Amazon.Ads.Sponsored.Products.AdExtension.Marketplaces],
            state: Amazon.Ads.Sponsored.Products.AdExtension.State,
            adExtensionStatus: String?,
            adGroupId: String?,
            adId: String?,
            status: Amazon.Ads.Sponsored.Products.Status?
        ) {
            self.adExtensionId = adExtensionId
            self.adExtensionSettings = adExtensionSettings
            self.adExtensionType = adExtensionType
            self.adProduct = adProduct
            self.creationDateTime = creationDateTime
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaceScope = marketplaceScope
            self.marketplaces = marketplaces
            self.state = state
            self.adExtensionStatus = adExtensionStatus
            self.adGroupId = adGroupId
            self.adId = adId
            self.status = status
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdExtension.AdExtensionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROMPTS": .prompts
            case "VIDEO": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prompts: "PROMPTS"
        case .video: "VIDEO"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdExtension.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.AdExtension.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.AdExtension.Marketplaces {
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

extension Amazon.Ads.Sponsored.Products.AdExtension.State {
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

extension Amazon.Ads.Sponsored.Products.AdExtension {
    public enum AdExtensionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prompts
        case video
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.AdExtension {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.AdExtension {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case singleMarketplace = "SINGLE_MARKETPLACE"
    }
}

extension Amazon.Ads.Sponsored.Products.AdExtension {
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

extension Amazon.Ads.Sponsored.Products.AdExtension {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

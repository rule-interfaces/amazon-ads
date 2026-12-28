public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdExtension: Hashable, Sendable, JSON.Coded {
        @Named("adExtensionId")
        public var adExtensionId: String
        @Named("adExtensionSettings")
        public var adExtensionSettings: Amazon.Ads.Sponsored.Products.Global.AdExtension.AdExtensionSettings
        @Named("adExtensionType")
        public let adExtensionType: Amazon.Ads.Sponsored.Products.Global.AdExtension.AdExtensionType
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.Global.AdExtension.AdProduct
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Products.Global.AdExtension.MarketplaceScope
        public var marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdExtension.Marketplaces]
        public var state: Amazon.Ads.Sponsored.Products.Global.AdExtension.State
        @Named("adExtensionStatus")
        public var adExtensionStatus: String?
        @Named("adGroupId")
        public var adGroupId: String?
        @Named("adId")
        public var adId: String?

        public init(
            adExtensionId: String,
            adExtensionSettings: Amazon.Ads.Sponsored.Products.Global.AdExtension.AdExtensionSettings,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdExtension.Marketplaces],
            state: Amazon.Ads.Sponsored.Products.Global.AdExtension.State,
            adExtensionStatus: String? = nil,
            adGroupId: String? = nil,
            adId: String? = nil
        ) {
            self.adExtensionId = adExtensionId
            self.adExtensionSettings = adExtensionSettings
            self.creationDateTime = creationDateTime
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaces = marketplaces
            self.state = state
            self.adExtensionStatus = adExtensionStatus
            self.adGroupId = adGroupId
            self.adId = adId
            self.adExtensionType = .prompts
            self.adProduct = .sponsoredProducts
            self.marketplaceScope = .global
        }

        private init(
            adExtensionId: String,
            adExtensionSettings: Amazon.Ads.Sponsored.Products.Global.AdExtension.AdExtensionSettings,
            adExtensionType: Amazon.Ads.Sponsored.Products.Global.AdExtension.AdExtensionType,
            adProduct: Amazon.Ads.Sponsored.Products.Global.AdExtension.AdProduct,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceScope: Amazon.Ads.Sponsored.Products.Global.AdExtension.MarketplaceScope,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdExtension.Marketplaces],
            state: Amazon.Ads.Sponsored.Products.Global.AdExtension.State,
            adExtensionStatus: String?,
            adGroupId: String?,
            adId: String?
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
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtension.AdExtensionType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtension.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtension.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtension.Marketplaces {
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

extension Amazon.Ads.Sponsored.Products.Global.AdExtension.State {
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

extension Amazon.Ads.Sponsored.Products.Global.AdExtension {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdExtensionSettings: Hashable, Sendable, JSON.Coded {
        @Named("promptExtension")
        public var promptExtension: Amazon.Ads.Sponsored.Products.Global.PromptExtension

        public init(promptExtension: Amazon.Ads.Sponsored.Products.Global.PromptExtension) {
            self.promptExtension = promptExtension
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtension {
    public enum AdExtensionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prompts = "PROMPTS"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtension {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtension {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case global = "GLOBAL"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtension {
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

extension Amazon.Ads.Sponsored.Products.Global.AdExtension {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

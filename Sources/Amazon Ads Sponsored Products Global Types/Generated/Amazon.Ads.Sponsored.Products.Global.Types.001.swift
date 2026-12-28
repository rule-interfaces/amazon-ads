import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdExtensionCreate: Hashable, Sendable, JSON.Coded {
        @Named("adExtensionSettings")
        public var adExtensionSettings: Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.AdExtensionSettings
        @Named("adExtensionType")
        public let adExtensionType: Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.AdExtensionType
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.AdProduct
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.MarketplaceScope
        public var marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.Marketplaces]
        public var state: Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.State
        @Named("adExtensionStatus")
        public var adExtensionStatus: String?
        @Named("adGroupId")
        public var adGroupId: String?
        @Named("adId")
        public var adId: String?

        public init(
            adExtensionSettings: Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.AdExtensionSettings,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.Marketplaces],
            state: Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.State,
            adExtensionStatus: String? = nil,
            adGroupId: String? = nil,
            adId: String? = nil
        ) {
            self.adExtensionSettings = adExtensionSettings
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
            adExtensionSettings: Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.AdExtensionSettings,
            adExtensionType: Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.AdExtensionType,
            adProduct: Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.AdProduct,
            marketplaceScope: Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.MarketplaceScope,
            marketplaces: [Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.Marketplaces],
            state: Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.State,
            adExtensionStatus: String?,
            adGroupId: String?,
            adId: String?
        ) {
            self.adExtensionSettings = adExtensionSettings
            self.adExtensionType = adExtensionType
            self.adProduct = adProduct
            self.marketplaceScope = marketplaceScope
            self.marketplaces = marketplaces
            self.state = state
            self.adExtensionStatus = adExtensionStatus
            self.adGroupId = adGroupId
            self.adId = adId
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.AdExtensionType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.Marketplaces {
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

extension Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate.State {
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

extension Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdExtensionSettings: Hashable, Sendable, JSON.Coded {
        @Named("promptExtension")
        public var promptExtension: Amazon.Ads.Sponsored.Products.Global.CreatePromptExtension

        public init(promptExtension: Amazon.Ads.Sponsored.Products.Global.CreatePromptExtension) {
            self.promptExtension = promptExtension
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate {
    public enum AdExtensionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prompts = "PROMPTS"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case global = "GLOBAL"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate {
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

extension Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

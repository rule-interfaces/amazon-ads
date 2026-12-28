public import Amazon_Ads_DSP_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ad: Hashable, Sendable, JSON.Coded {
        @Named("adId")
        public var adId: String
        @Named("adProduct")
        public let adProduct: Amazon.Ads.DSP.Ad.AdProduct
        @Named("adType")
        public var adType: Amazon.Ads.DSP.Ad.AdType
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var creative: Amazon.Ads.DSP.Creative
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceScope")
        public let marketplaceScope: Amazon.Ads.DSP.Ad.MarketplaceScope
        public var name: String
        public var state: Amazon.Ads.DSP.Ad.State
        public var marketplaces: [Amazon.Ads.DSP.Ad.Marketplaces]?
        public var status: Amazon.Ads.DSP.Status?
        public var tags: [Amazon.Ads.DSP.Tag]?

        public init(
            adId: String,
            adType: Amazon.Ads.DSP.Ad.AdType,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            creative: Amazon.Ads.DSP.Creative,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            state: Amazon.Ads.DSP.Ad.State,
            marketplaces: [Amazon.Ads.DSP.Ad.Marketplaces]? = nil,
            status: Amazon.Ads.DSP.Status? = nil,
            tags: [Amazon.Ads.DSP.Tag]? = nil
        ) {
            self.adId = adId
            self.adType = adType
            self.creationDateTime = creationDateTime
            self.creative = creative
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.name = name
            self.state = state
            self.marketplaces = marketplaces
            self.status = status
            self.tags = tags
            self.adProduct = .amazonDsp
            self.marketplaceScope = .singleMarketplace
        }

        private init(
            adId: String,
            adProduct: Amazon.Ads.DSP.Ad.AdProduct,
            adType: Amazon.Ads.DSP.Ad.AdType,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            creative: Amazon.Ads.DSP.Creative,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceScope: Amazon.Ads.DSP.Ad.MarketplaceScope,
            name: String,
            state: Amazon.Ads.DSP.Ad.State,
            marketplaces: [Amazon.Ads.DSP.Ad.Marketplaces]?,
            status: Amazon.Ads.DSP.Status?,
            tags: [Amazon.Ads.DSP.Tag]?
        ) {
            self.adId = adId
            self.adProduct = adProduct
            self.adType = adType
            self.creationDateTime = creationDateTime
            self.creative = creative
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaceScope = marketplaceScope
            self.name = name
            self.state = state
            self.marketplaces = marketplaces
            self.status = status
            self.tags = tags
        }
    }
}

extension Amazon.Ads.DSP.Ad.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.Ad.AdType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUDIO": .audio
            case "COMPONENT": .component
            case "DISPLAY": .display
            case "THIRD_PARTY": .thirdParty
            case "VIDEO": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audio: "AUDIO"
        case .component: "COMPONENT"
        case .display: "DISPLAY"
        case .thirdParty: "THIRD_PARTY"
        case .video: "VIDEO"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.Ad.MarketplaceScope {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.Ad.Marketplaces {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AE": .ae
            case "AU": .au
            case "BR": .br
            case "CA": .ca
            case "DE": .de
            case "ES": .es
            case "FR": .fr
            case "GB": .gb
            case "IN": .`in`
            case "IT": .it
            case "JP": .jp
            case "MX": .mx
            case "NL": .nl
            case "SA": .sa
            case "SE": .se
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
        case .br: "BR"
        case .ca: "CA"
        case .de: "DE"
        case .es: "ES"
        case .fr: "FR"
        case .gb: "GB"
        case .`in`: "IN"
        case .it: "IT"
        case .jp: "JP"
        case .mx: "MX"
        case .nl: "NL"
        case .sa: "SA"
        case .se: "SE"
        case .tr: "TR"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.Ad.State {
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

extension Amazon.Ads.DSP.Ad {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonDsp = "AMAZON_DSP"
    }
}

extension Amazon.Ads.DSP.Ad {
    public enum AdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audio
        case component
        case display
        case thirdParty
        case video
        case other(String)
    }
}

extension Amazon.Ads.DSP.Ad {
    public enum MarketplaceScope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case singleMarketplace = "SINGLE_MARKETPLACE"
    }
}

extension Amazon.Ads.DSP.Ad {
    public enum Marketplaces: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ae
        case au
        case br
        case ca
        case de
        case es
        case fr
        case gb
        case `in`
        case it
        case jp
        case mx
        case nl
        case sa
        case se
        case tr
        case us
        case other(String)
    }
}

extension Amazon.Ads.DSP.Ad {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

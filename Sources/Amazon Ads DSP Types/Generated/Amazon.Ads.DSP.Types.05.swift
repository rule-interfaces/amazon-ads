public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdCreate: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.DSP.AdCreate.AdProduct
        @Named("adType")
        public var adType: Amazon.Ads.DSP.AdCreate.AdType
        public var creative: Amazon.Ads.DSP.CreateCreative
        public var name: String
        public var state: Amazon.Ads.DSP.AdCreate.State
        public var marketplaces: [Amazon.Ads.DSP.AdCreate.Marketplaces]?
        public var tags: [Amazon.Ads.DSP.CreateTag]?

        public init(
            adType: Amazon.Ads.DSP.AdCreate.AdType,
            creative: Amazon.Ads.DSP.CreateCreative,
            name: String,
            state: Amazon.Ads.DSP.AdCreate.State,
            marketplaces: [Amazon.Ads.DSP.AdCreate.Marketplaces]? = nil,
            tags: [Amazon.Ads.DSP.CreateTag]? = nil
        ) {
            self.adType = adType
            self.creative = creative
            self.name = name
            self.state = state
            self.marketplaces = marketplaces
            self.tags = tags
            self.adProduct = .amazonDsp
        }

        private init(
            adProduct: Amazon.Ads.DSP.AdCreate.AdProduct,
            adType: Amazon.Ads.DSP.AdCreate.AdType,
            creative: Amazon.Ads.DSP.CreateCreative,
            name: String,
            state: Amazon.Ads.DSP.AdCreate.State,
            marketplaces: [Amazon.Ads.DSP.AdCreate.Marketplaces]?,
            tags: [Amazon.Ads.DSP.CreateTag]?
        ) {
            self.adProduct = adProduct
            self.adType = adType
            self.creative = creative
            self.name = name
            self.state = state
            self.marketplaces = marketplaces
            self.tags = tags
        }
    }
}

extension Amazon.Ads.DSP.AdCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.AdCreate.AdType {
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

extension Amazon.Ads.DSP.AdCreate.Marketplaces {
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

extension Amazon.Ads.DSP.AdCreate.State {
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

extension Amazon.Ads.DSP.AdCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonDsp = "AMAZON_DSP"
    }
}

extension Amazon.Ads.DSP.AdCreate {
    public enum AdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audio
        case component
        case display
        case thirdParty
        case video
        case other(String)
    }
}

extension Amazon.Ads.DSP.AdCreate {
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

extension Amazon.Ads.DSP.AdCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

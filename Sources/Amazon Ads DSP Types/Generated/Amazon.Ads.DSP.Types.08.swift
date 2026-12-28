public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdUpdate: Hashable, Sendable, JSON.Coded {
        @Named("adId")
        public var adId: String
        public var creative: Amazon.Ads.DSP.UpdateCreative?
        public var marketplaces: [Amazon.Ads.DSP.AdUpdate.Marketplaces]?
        public var name: String?
        public var state: Amazon.Ads.DSP.AdUpdate.State?
        public var tags: [Amazon.Ads.DSP.CreateTag]?

        public init(
            adId: String,
            creative: Amazon.Ads.DSP.UpdateCreative? = nil,
            marketplaces: [Amazon.Ads.DSP.AdUpdate.Marketplaces]? = nil,
            name: String? = nil,
            state: Amazon.Ads.DSP.AdUpdate.State? = nil,
            tags: [Amazon.Ads.DSP.CreateTag]? = nil
        ) {
            self.adId = adId
            self.creative = creative
            self.marketplaces = marketplaces
            self.name = name
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.DSP.AdUpdate.Marketplaces {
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

extension Amazon.Ads.DSP.AdUpdate.State {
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

extension Amazon.Ads.DSP.AdUpdate {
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

extension Amazon.Ads.DSP.AdUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

public import Amazon_Ads_DSP_Types_1
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForecastMetric: Hashable, Sendable, JSON.Coded {
        public var metric: Amazon.Ads.DSP.ForecastMetric.Metric
        public var value: Amazon.Ads.DSP.ForecastValue
        public var periodicity: Amazon.Ads.DSP.ForecastMetric.Periodicity?

        public init(metric: Amazon.Ads.DSP.ForecastMetric.Metric, value: Amazon.Ads.DSP.ForecastValue, periodicity: Amazon.Ads.DSP.ForecastMetric.Periodicity? = nil) {
            self.metric = metric
            self.value = value
            self.periodicity = periodicity
        }
    }
}

extension Amazon.Ads.DSP.ForecastMetric.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AIMP": .aimp
            case "AREA": .area
            case "CAS": .cas
            case "CPA": .cpa
            case "CPC": .cpc
            case "CPM": .cpm
            case "DC": .dc
            case "EIMP": .eimp
            case "EREA": .erea
            case "IREA": .irea
            case "ROAS": .roas
            case "TAS": .tas
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aimp: "AIMP"
        case .area: "AREA"
        case .cas: "CAS"
        case .cpa: "CPA"
        case .cpc: "CPC"
        case .cpm: "CPM"
        case .dc: "DC"
        case .eimp: "EIMP"
        case .erea: "EREA"
        case .irea: "IREA"
        case .roas: "ROAS"
        case .tas: "TAS"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.ForecastMetric.Periodicity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAILY": .daily
            case "LIFETIME": .lifetime
            case "MONTHLY": .monthly
            case "WEEKLY": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "DAILY"
        case .lifetime: "LIFETIME"
        case .monthly: "MONTHLY"
        case .weekly: "WEEKLY"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.ForecastMetric {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aimp
        case area
        case cas
        case cpa
        case cpc
        case cpm
        case dc
        case eimp
        case erea
        case irea
        case roas
        case tas
        case other(String)
    }
}

extension Amazon.Ads.DSP.ForecastMetric {
    public enum Periodicity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case lifetime
        case monthly
        case weekly
        case other(String)
    }
}

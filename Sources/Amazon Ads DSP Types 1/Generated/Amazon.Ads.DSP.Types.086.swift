import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForecastMetricsDescription: Hashable, Sendable, JSON.Coded {
        @Named("allMetrics")
        public var allMetrics: Bool
        @Named("selectedMetrics")
        public var selectedMetrics: [Amazon.Ads.DSP.ForecastMetricsDescription.SelectedMetrics]?

        public init(allMetrics: Bool, selectedMetrics: [Amazon.Ads.DSP.ForecastMetricsDescription.SelectedMetrics]? = nil) {
            self.allMetrics = allMetrics
            self.selectedMetrics = selectedMetrics
        }
    }
}

extension Amazon.Ads.DSP.ForecastMetricsDescription.SelectedMetrics {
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

extension Amazon.Ads.DSP.ForecastMetricsDescription {
    public enum SelectedMetrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

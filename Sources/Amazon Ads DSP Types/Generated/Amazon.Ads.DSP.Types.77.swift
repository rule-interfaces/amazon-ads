public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replanning: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var title: String
        public var curves: [Amazon.Ads.DSP.Curve]?
        @Named("deliverInFullConfidence")
        public var deliverInFullConfidence: Amazon.Ads.DSP.DeliverInFullConfidence?
        public var metrics: [Amazon.Ads.DSP.ForecastMetric]?
        @Named("scenarioFlight")
        public var scenarioFlight: Amazon.Ads.DSP.ForecastFlight?
        @Named("scenarioType")
        public var scenarioType: String?
        @Named("selectedMetrics")
        public var selectedMetrics: [Amazon.Ads.DSP.Replanning.SelectedMetrics]?

        public init(
            content: String,
            title: String,
            curves: [Amazon.Ads.DSP.Curve]? = nil,
            deliverInFullConfidence: Amazon.Ads.DSP.DeliverInFullConfidence? = nil,
            metrics: [Amazon.Ads.DSP.ForecastMetric]? = nil,
            scenarioFlight: Amazon.Ads.DSP.ForecastFlight? = nil,
            scenarioType: String? = nil,
            selectedMetrics: [Amazon.Ads.DSP.Replanning.SelectedMetrics]? = nil
        ) {
            self.content = content
            self.title = title
            self.curves = curves
            self.deliverInFullConfidence = deliverInFullConfidence
            self.metrics = metrics
            self.scenarioFlight = scenarioFlight
            self.scenarioType = scenarioType
            self.selectedMetrics = selectedMetrics
        }
    }
}

extension Amazon.Ads.DSP.Replanning.SelectedMetrics {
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

extension Amazon.Ads.DSP.Replanning {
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

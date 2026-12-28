public import Amazon_Ads_DSP_Types_1
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct YPoint: Hashable, Sendable, JSON.Coded {
        public var label: Amazon.Ads.DSP.YPoint.Label
        public var value: Amazon.Ads.DSP.ForecastValue

        public init(label: Amazon.Ads.DSP.YPoint.Label, value: Amazon.Ads.DSP.ForecastValue) {
            self.label = label
            self.value = value
        }
    }
}

extension Amazon.Ads.DSP.YPoint.Label {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AIMP": .aimp
            case "AREA": .area
            case "BID": .bid
            case "CAS": .cas
            case "CPA": .cpa
            case "CPC": .cpc
            case "CPM": .cpm
            case "DC": .dc
            case "EIMP": .eimp
            case "EREA": .erea
            case "ROAS": .roas
            case "SPEND": .spend
            case "TAS": .tas
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aimp: "AIMP"
        case .area: "AREA"
        case .bid: "BID"
        case .cas: "CAS"
        case .cpa: "CPA"
        case .cpc: "CPC"
        case .cpm: "CPM"
        case .dc: "DC"
        case .eimp: "EIMP"
        case .erea: "EREA"
        case .roas: "ROAS"
        case .spend: "SPEND"
        case .tas: "TAS"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.YPoint {
    public enum Label: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aimp
        case area
        case bid
        case cas
        case cpa
        case cpc
        case cpm
        case dc
        case eimp
        case erea
        case roas
        case spend
        case tas
        case other(String)
    }
}

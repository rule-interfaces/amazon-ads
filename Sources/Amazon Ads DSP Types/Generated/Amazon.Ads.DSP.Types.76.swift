public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Curve: Hashable, Sendable, JSON.Coded {
        @Named("focusPoint")
        public var focusPoint: [Amazon.Ads.DSP.Point]?
        public var periodicity: Amazon.Ads.DSP.Curve.Periodicity?
        public var points: [Amazon.Ads.DSP.Point]?

        public init(focusPoint: [Amazon.Ads.DSP.Point]? = nil, periodicity: Amazon.Ads.DSP.Curve.Periodicity? = nil, points: [Amazon.Ads.DSP.Point]? = nil) {
            self.focusPoint = focusPoint
            self.periodicity = periodicity
            self.points = points
        }
    }
}

extension Amazon.Ads.DSP.Curve.Periodicity {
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

extension Amazon.Ads.DSP.Curve {
    public enum Periodicity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case lifetime
        case monthly
        case weekly
        case other(String)
    }
}

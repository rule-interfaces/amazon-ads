public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliverInFullConfidence: Hashable, Sendable, JSON.Coded {
        public var value: Amazon.Ads.DSP.DeliverInFullConfidence.Value

        public init(value: Amazon.Ads.DSP.DeliverInFullConfidence.Value) {
            self.value = value
        }
    }
}

extension Amazon.Ads.DSP.DeliverInFullConfidence.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HIGH": .high
            case "LOW": .low
            case "MEDIUM": .medium
            case "UNAVAILABLE": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "HIGH"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .unavailable: "UNAVAILABLE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.DeliverInFullConfidence {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case medium
        case unavailable
        case other(String)
    }
}

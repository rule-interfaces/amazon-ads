public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVideoContentDurationTarget: Hashable, Sendable, JSON.Coded {
        public var duration: Amazon.Ads.DSP.CreateVideoContentDurationTarget.Duration

        public init(duration: Amazon.Ads.DSP.CreateVideoContentDurationTarget.Duration) {
            self.duration = duration
        }
    }
}

extension Amazon.Ads.DSP.CreateVideoContentDurationTarget.Duration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXTENDED": .extended
            case "LONG": .long
            case "MEDIUM": .medium
            case "SHORT": .short
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .extended: "EXTENDED"
        case .long: "LONG"
        case .medium: "MEDIUM"
        case .short: "SHORT"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateVideoContentDurationTarget {
    public enum Duration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case extended
        case long
        case medium
        case short
        case unknown
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateContentInstreamPositionTarget: Hashable, Sendable, JSON.Coded {
        @Named("instreamPosition")
        public var instreamPosition: Amazon.Ads.DSP.CreateContentInstreamPositionTarget.InstreamPosition

        public init(instreamPosition: Amazon.Ads.DSP.CreateContentInstreamPositionTarget.InstreamPosition) {
            self.instreamPosition = instreamPosition
        }
    }
}

extension Amazon.Ads.DSP.CreateContentInstreamPositionTarget.InstreamPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MID_ROLL": .midRoll
            case "POST_ROLL": .postRoll
            case "PRE_ROLL": .preRoll
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .midRoll: "MID_ROLL"
        case .postRoll: "POST_ROLL"
        case .preRoll: "PRE_ROLL"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateContentInstreamPositionTarget {
    public enum InstreamPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case midRoll
        case postRoll
        case preRoll
        case unknown
        case other(String)
    }
}

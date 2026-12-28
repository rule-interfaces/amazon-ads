import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFoldPositionTarget: Hashable, Sendable, JSON.Coded {
        @Named("foldPosition")
        public var foldPosition: Amazon.Ads.DSP.CreateFoldPositionTarget.FoldPosition

        public init(foldPosition: Amazon.Ads.DSP.CreateFoldPositionTarget.FoldPosition) {
            self.foldPosition = foldPosition
        }
    }
}

extension Amazon.Ads.DSP.CreateFoldPositionTarget.FoldPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ABOVE_THE_FOLD": .aboveTheFold
            case "BELOW_THE_FOLD": .belowTheFold
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aboveTheFold: "ABOVE_THE_FOLD"
        case .belowTheFold: "BELOW_THE_FOLD"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateFoldPositionTarget {
    public enum FoldPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aboveTheFold
        case belowTheFold
        case unknown
        case other(String)
    }
}

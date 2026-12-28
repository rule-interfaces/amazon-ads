import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateContentOutstreamPositionTarget: Hashable, Sendable, JSON.Coded {
        @Named("outstreamPosition")
        public var outstreamPosition: Amazon.Ads.DSP.CreateContentOutstreamPositionTarget.OutstreamPosition

        public init(outstreamPosition: Amazon.Ads.DSP.CreateContentOutstreamPositionTarget.OutstreamPosition) {
            self.outstreamPosition = outstreamPosition
        }
    }
}

extension Amazon.Ads.DSP.CreateContentOutstreamPositionTarget.OutstreamPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOMPANYING_CONTENT": .accompanyingContent
            case "INTERSTITIAL": .interstitial
            case "STANDALONE": .standalone
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accompanyingContent: "ACCOMPANYING_CONTENT"
        case .interstitial: "INTERSTITIAL"
        case .standalone: "STANDALONE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateContentOutstreamPositionTarget {
    public enum OutstreamPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accompanyingContent
        case interstitial
        case standalone
        case unknown
        case other(String)
    }
}

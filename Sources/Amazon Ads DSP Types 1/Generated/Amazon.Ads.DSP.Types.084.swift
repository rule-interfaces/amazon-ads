import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateNativeContentPositionTarget: Hashable, Sendable, JSON.Coded {
        @Named("nativePosition")
        public var nativePosition: Amazon.Ads.DSP.CreateNativeContentPositionTarget.NativePosition

        public init(nativePosition: Amazon.Ads.DSP.CreateNativeContentPositionTarget.NativePosition) {
            self.nativePosition = nativePosition
        }
    }
}

extension Amazon.Ads.DSP.CreateNativeContentPositionTarget.NativePosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_ARTICLE": .inArticle
            case "IN_FEED": .inFeed
            case "PERIPHERAL": .peripheral
            case "RECOMMENDATION": .recommendation
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inArticle: "IN_ARTICLE"
        case .inFeed: "IN_FEED"
        case .peripheral: "PERIPHERAL"
        case .recommendation: "RECOMMENDATION"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateNativeContentPositionTarget {
    public enum NativePosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inArticle
        case inFeed
        case peripheral
        case recommendation
        case unknown
        case other(String)
    }
}

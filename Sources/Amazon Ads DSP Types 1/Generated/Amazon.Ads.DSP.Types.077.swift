import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAdPlayerSizeTarget: Hashable, Sendable, JSON.Coded {
        @Named("adPlayerSize")
        public var adPlayerSize: Amazon.Ads.DSP.CreateAdPlayerSizeTarget.AdPlayerSize

        public init(adPlayerSize: Amazon.Ads.DSP.CreateAdPlayerSizeTarget.AdPlayerSize) {
            self.adPlayerSize = adPlayerSize
        }
    }
}

extension Amazon.Ads.DSP.CreateAdPlayerSizeTarget.AdPlayerSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LARGE": .large
            case "MEDIUM": .medium
            case "SMALL": .small
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .large: "LARGE"
        case .medium: "MEDIUM"
        case .small: "SMALL"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateAdPlayerSizeTarget {
    public enum AdPlayerSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case large
        case medium
        case small
        case unknown
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAdInitiationTarget: Hashable, Sendable, JSON.Coded {
        @Named("videoInitiationType")
        public var videoInitiationType: Amazon.Ads.DSP.CreateAdInitiationTarget.VideoInitiationType

        public init(videoInitiationType: Amazon.Ads.DSP.CreateAdInitiationTarget.VideoInitiationType) {
            self.videoInitiationType = videoInitiationType
        }
    }
}

extension Amazon.Ads.DSP.CreateAdInitiationTarget.VideoInitiationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTOPLAY": .autoplay
            case "UNKNOWN": .unknown
            case "USER_INITIATED": .userInitiated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoplay: "AUTOPLAY"
        case .unknown: "UNKNOWN"
        case .userInitiated: "USER_INITIATED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateAdInitiationTarget {
    public enum VideoInitiationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoplay
        case unknown
        case userInitiated
        case other(String)
    }
}

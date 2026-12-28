import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAppTarget: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String
        @Named("appType")
        public var appType: Amazon.Ads.DSP.CreateAppTarget.AppType

        public init(appId: String, appType: Amazon.Ads.DSP.CreateAppTarget.AppType) {
            self.appId = appId
            self.appType = appType
        }
    }
}

extension Amazon.Ads.DSP.CreateAppTarget.AppType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MOBILE": .mobile
            case "STREAMING_TV": .streamingTv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mobile: "MOBILE"
        case .streamingTv: "STREAMING_TV"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateAppTarget {
    public enum AppType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mobile
        case streamingTv
        case other(String)
    }
}

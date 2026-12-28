import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegralAdScienceFraudInvalidTraffic: Hashable, Sendable, JSON.Coded {
        @Named("targetSetting")
        public var targetSetting: Amazon.Ads.DSP.IntegralAdScienceFraudInvalidTraffic.TargetSetting?

        public init(targetSetting: Amazon.Ads.DSP.IntegralAdScienceFraudInvalidTraffic.TargetSetting? = nil) {
            self.targetSetting = targetSetting
        }
    }
}

extension Amazon.Ads.DSP.IntegralAdScienceFraudInvalidTraffic.TargetSetting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "FRAUD_INVALID_TRAFFIC_EXCLUDE_HIGH_MODERATE_RISK": .fraudInvalidTrafficExcludeHighModerateRisk
            case "FRAUD_INVALID_TRAFFIC_EXCLUDE_HIGH_RISK": .fraudInvalidTrafficExcludeHighRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .fraudInvalidTrafficExcludeHighModerateRisk: "FRAUD_INVALID_TRAFFIC_EXCLUDE_HIGH_MODERATE_RISK"
        case .fraudInvalidTrafficExcludeHighRisk: "FRAUD_INVALID_TRAFFIC_EXCLUDE_HIGH_RISK"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.IntegralAdScienceFraudInvalidTraffic {
    public enum TargetSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case fraudInvalidTrafficExcludeHighModerateRisk
        case fraudInvalidTrafficExcludeHighRisk
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDoubleVerifyFraudInvalidTraffic: Hashable, Sendable, JSON.Coded {
        @Named("blockAppAndSites")
        public var blockAppAndSites: Bool?
        @Named("excludeAppsAndSites")
        public var excludeAppsAndSites: Amazon.Ads.DSP.CreateDoubleVerifyFraudInvalidTraffic.ExcludeAppsAndSites?
        @Named("excludeImpressions")
        public var excludeImpressions: Bool?

        public init(blockAppAndSites: Bool? = nil, excludeAppsAndSites: Amazon.Ads.DSP.CreateDoubleVerifyFraudInvalidTraffic.ExcludeAppsAndSites? = nil, excludeImpressions: Bool? = nil) {
            self.blockAppAndSites = blockAppAndSites
            self.excludeAppsAndSites = excludeAppsAndSites
            self.excludeImpressions = excludeImpressions
        }
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyFraudInvalidTraffic.ExcludeAppsAndSites {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "FRAUD_TRAFFIC_LEVEL_GTE_02": .fraudTrafficLevelGte02
            case "FRAUD_TRAFFIC_LEVEL_GTE_04": .fraudTrafficLevelGte04
            case "FRAUD_TRAFFIC_LEVEL_GTE_06": .fraudTrafficLevelGte06
            case "FRAUD_TRAFFIC_LEVEL_GTE_08": .fraudTrafficLevelGte08
            case "FRAUD_TRAFFIC_LEVEL_GTE_10": .fraudTrafficLevelGte10
            case "FRAUD_TRAFFIC_LEVEL_GTE_100": .fraudTrafficLevelGte100
            case "FRAUD_TRAFFIC_LEVEL_GTE_25": .fraudTrafficLevelGte25
            case "FRAUD_TRAFFIC_LEVEL_GTE_50": .fraudTrafficLevelGte50
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .fraudTrafficLevelGte02: "FRAUD_TRAFFIC_LEVEL_GTE_02"
        case .fraudTrafficLevelGte04: "FRAUD_TRAFFIC_LEVEL_GTE_04"
        case .fraudTrafficLevelGte06: "FRAUD_TRAFFIC_LEVEL_GTE_06"
        case .fraudTrafficLevelGte08: "FRAUD_TRAFFIC_LEVEL_GTE_08"
        case .fraudTrafficLevelGte10: "FRAUD_TRAFFIC_LEVEL_GTE_10"
        case .fraudTrafficLevelGte100: "FRAUD_TRAFFIC_LEVEL_GTE_100"
        case .fraudTrafficLevelGte25: "FRAUD_TRAFFIC_LEVEL_GTE_25"
        case .fraudTrafficLevelGte50: "FRAUD_TRAFFIC_LEVEL_GTE_50"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyFraudInvalidTraffic {
    public enum ExcludeAppsAndSites: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case fraudTrafficLevelGte02
        case fraudTrafficLevelGte04
        case fraudTrafficLevelGte06
        case fraudTrafficLevelGte08
        case fraudTrafficLevelGte10
        case fraudTrafficLevelGte100
        case fraudTrafficLevelGte25
        case fraudTrafficLevelGte50
        case other(String)
    }
}

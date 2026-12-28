import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTargetingSettings: Hashable, Sendable, JSON.Coded {
        @Named("amazonViewability")
        public var amazonViewability: Amazon.Ads.DSP.CreateAmazonViewability
        @Named("timeZoneType")
        public var timeZoneType: Amazon.Ads.DSP.CreateTargetingSettings.TimeZoneType
        @Named("userLocationSignal")
        public var userLocationSignal: Amazon.Ads.DSP.CreateTargetingSettings.UserLocationSignal
        @Named("automatedTargetingTactic")
        public var automatedTargetingTactic: Amazon.Ads.DSP.CreateTargetingSettings.AutomatedTargetingTactic?
        @Named("defaultAudienceTargetingMatchType")
        public var defaultAudienceTargetingMatchType: Amazon.Ads.DSP.CreateTargetingSettings.DefaultAudienceTargetingMatchType?
        @Named("enableLanguageTargeting")
        public var enableLanguageTargeting: Bool?
        @Named("tacticsConvertersExclusionType")
        public var tacticsConvertersExclusionType: Amazon.Ads.DSP.CreateTargetingSettings.TacticsConvertersExclusionType?
        @Named("targetedPGDealId")
        public var targetedPgDealId: String?
        @Named("videoCompletionTier")
        public var videoCompletionTier: Amazon.Ads.DSP.CreateTargetingSettings.VideoCompletionTier?

        public init(
            amazonViewability: Amazon.Ads.DSP.CreateAmazonViewability,
            timeZoneType: Amazon.Ads.DSP.CreateTargetingSettings.TimeZoneType,
            userLocationSignal: Amazon.Ads.DSP.CreateTargetingSettings.UserLocationSignal,
            automatedTargetingTactic: Amazon.Ads.DSP.CreateTargetingSettings.AutomatedTargetingTactic? = nil,
            defaultAudienceTargetingMatchType: Amazon.Ads.DSP.CreateTargetingSettings.DefaultAudienceTargetingMatchType? = nil,
            enableLanguageTargeting: Bool? = nil,
            tacticsConvertersExclusionType: Amazon.Ads.DSP.CreateTargetingSettings.TacticsConvertersExclusionType? = nil,
            targetedPgDealId: String? = nil,
            videoCompletionTier: Amazon.Ads.DSP.CreateTargetingSettings.VideoCompletionTier? = nil
        ) {
            self.amazonViewability = amazonViewability
            self.timeZoneType = timeZoneType
            self.userLocationSignal = userLocationSignal
            self.automatedTargetingTactic = automatedTargetingTactic
            self.defaultAudienceTargetingMatchType = defaultAudienceTargetingMatchType
            self.enableLanguageTargeting = enableLanguageTargeting
            self.tacticsConvertersExclusionType = tacticsConvertersExclusionType
            self.targetedPgDealId = targetedPgDealId
            self.videoCompletionTier = videoCompletionTier
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetingSettings.AutomatedTargetingTactic {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWARENESS": .awareness
            case "CUSTOMER_ACQUISITION": .customerAcquisition
            case "MAXIMIZE_PERFORMANCE": .maximizePerformance
            case "PROSPECTING": .prospecting
            case "REMARKETING": .remarketing
            case "RETENTION": .retention
            case "SEARCH": .search
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awareness: "AWARENESS"
        case .customerAcquisition: "CUSTOMER_ACQUISITION"
        case .maximizePerformance: "MAXIMIZE_PERFORMANCE"
        case .prospecting: "PROSPECTING"
        case .remarketing: "REMARKETING"
        case .retention: "RETENTION"
        case .search: "SEARCH"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetingSettings.DefaultAudienceTargetingMatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXACT": .exact
            case "SIMILAR": .similar
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "EXACT"
        case .similar: "SIMILAR"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetingSettings.TacticsConvertersExclusionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_EXCLUSION": .noExclusion
            case "RECENT_CONVERTERS": .recentConverters
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noExclusion: "NO_EXCLUSION"
        case .recentConverters: "RECENT_CONVERTERS"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetingSettings.TimeZoneType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADVERTISER_REGION": .advertiserRegion
            case "VIEWER": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .advertiserRegion: "ADVERTISER_REGION"
        case .viewer: "VIEWER"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetingSettings.UserLocationSignal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CURRENT": .current
            case "MULTIPLE_SIGNALS": .multipleSignals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .current: "CURRENT"
        case .multipleSignals: "MULTIPLE_SIGNALS"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetingSettings.VideoCompletionTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_TIERS": .allTiers
            case "GREATER_THAN_10_PERCENT": .greaterThan10Percent
            case "GREATER_THAN_20_PERCENT": .greaterThan20Percent
            case "GREATER_THAN_30_PERCENT": .greaterThan30Percent
            case "GREATER_THAN_40_PERCENT": .greaterThan40Percent
            case "GREATER_THAN_50_PERCENT": .greaterThan50Percent
            case "GREATER_THAN_60_PERCENT": .greaterThan60Percent
            case "GREATER_THAN_70_PERCENT": .greaterThan70Percent
            case "GREATER_THAN_80_PERCENT": .greaterThan80Percent
            case "GREATER_THAN_90_PERCENT": .greaterThan90Percent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allTiers: "ALL_TIERS"
        case .greaterThan10Percent: "GREATER_THAN_10_PERCENT"
        case .greaterThan20Percent: "GREATER_THAN_20_PERCENT"
        case .greaterThan30Percent: "GREATER_THAN_30_PERCENT"
        case .greaterThan40Percent: "GREATER_THAN_40_PERCENT"
        case .greaterThan50Percent: "GREATER_THAN_50_PERCENT"
        case .greaterThan60Percent: "GREATER_THAN_60_PERCENT"
        case .greaterThan70Percent: "GREATER_THAN_70_PERCENT"
        case .greaterThan80Percent: "GREATER_THAN_80_PERCENT"
        case .greaterThan90Percent: "GREATER_THAN_90_PERCENT"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetingSettings {
    public enum AutomatedTargetingTactic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awareness
        case customerAcquisition
        case maximizePerformance
        case prospecting
        case remarketing
        case retention
        case search
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateTargetingSettings {
    public enum DefaultAudienceTargetingMatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case similar
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateTargetingSettings {
    public enum TacticsConvertersExclusionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noExclusion
        case recentConverters
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateTargetingSettings {
    public enum TimeZoneType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advertiserRegion
        case viewer
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateTargetingSettings {
    public enum UserLocationSignal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case current
        case multipleSignals
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateTargetingSettings {
    public enum VideoCompletionTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allTiers
        case greaterThan10Percent
        case greaterThan20Percent
        case greaterThan30Percent
        case greaterThan40Percent
        case greaterThan50Percent
        case greaterThan60Percent
        case greaterThan70Percent
        case greaterThan80Percent
        case greaterThan90Percent
        case other(String)
    }
}

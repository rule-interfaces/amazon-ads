public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTargetingSettings: Hashable, Sendable, JSON.Coded {
        @Named("amazonViewability")
        public var amazonViewability: Amazon.Ads.DSP.UpdateAmazonViewability?
        @Named("defaultAudienceTargetingMatchType")
        public var defaultAudienceTargetingMatchType: Amazon.Ads.DSP.UpdateTargetingSettings.DefaultAudienceTargetingMatchType?
        @Named("enableLanguageTargeting")
        public var enableLanguageTargeting: Bool?
        @Named("tacticsConvertersExclusionType")
        public var tacticsConvertersExclusionType: Amazon.Ads.DSP.UpdateTargetingSettings.TacticsConvertersExclusionType?
        @Named("targetedPGDealId")
        public var targetedPgDealId: String?
        @Named("timeZoneType")
        public var timeZoneType: Amazon.Ads.DSP.UpdateTargetingSettings.TimeZoneType?
        @Named("userLocationSignal")
        public var userLocationSignal: Amazon.Ads.DSP.UpdateTargetingSettings.UserLocationSignal?
        @Named("videoCompletionTier")
        public var videoCompletionTier: Amazon.Ads.DSP.UpdateTargetingSettings.VideoCompletionTier?

        public init(
            amazonViewability: Amazon.Ads.DSP.UpdateAmazonViewability? = nil,
            defaultAudienceTargetingMatchType: Amazon.Ads.DSP.UpdateTargetingSettings.DefaultAudienceTargetingMatchType? = nil,
            enableLanguageTargeting: Bool? = nil,
            tacticsConvertersExclusionType: Amazon.Ads.DSP.UpdateTargetingSettings.TacticsConvertersExclusionType? = nil,
            targetedPgDealId: String? = nil,
            timeZoneType: Amazon.Ads.DSP.UpdateTargetingSettings.TimeZoneType? = nil,
            userLocationSignal: Amazon.Ads.DSP.UpdateTargetingSettings.UserLocationSignal? = nil,
            videoCompletionTier: Amazon.Ads.DSP.UpdateTargetingSettings.VideoCompletionTier? = nil
        ) {
            self.amazonViewability = amazonViewability
            self.defaultAudienceTargetingMatchType = defaultAudienceTargetingMatchType
            self.enableLanguageTargeting = enableLanguageTargeting
            self.tacticsConvertersExclusionType = tacticsConvertersExclusionType
            self.targetedPgDealId = targetedPgDealId
            self.timeZoneType = timeZoneType
            self.userLocationSignal = userLocationSignal
            self.videoCompletionTier = videoCompletionTier
        }
    }
}

extension Amazon.Ads.DSP.UpdateTargetingSettings.DefaultAudienceTargetingMatchType {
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

extension Amazon.Ads.DSP.UpdateTargetingSettings.TacticsConvertersExclusionType {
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

extension Amazon.Ads.DSP.UpdateTargetingSettings.TimeZoneType {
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

extension Amazon.Ads.DSP.UpdateTargetingSettings.UserLocationSignal {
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

extension Amazon.Ads.DSP.UpdateTargetingSettings.VideoCompletionTier {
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

extension Amazon.Ads.DSP.UpdateTargetingSettings {
    public enum DefaultAudienceTargetingMatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case similar
        case other(String)
    }
}

extension Amazon.Ads.DSP.UpdateTargetingSettings {
    public enum TacticsConvertersExclusionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noExclusion
        case recentConverters
        case other(String)
    }
}

extension Amazon.Ads.DSP.UpdateTargetingSettings {
    public enum TimeZoneType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advertiserRegion
        case viewer
        case other(String)
    }
}

extension Amazon.Ads.DSP.UpdateTargetingSettings {
    public enum UserLocationSignal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case current
        case multipleSignals
        case other(String)
    }
}

extension Amazon.Ads.DSP.UpdateTargetingSettings {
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

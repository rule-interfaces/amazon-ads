public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetingSettings: Hashable, Sendable, JSON.Coded {
        @Named("amazonViewability")
        public var amazonViewability: Amazon.Ads.DSP.AmazonViewability
        @Named("timeZoneType")
        public var timeZoneType: Amazon.Ads.DSP.TargetingSettings.TimeZoneType
        @Named("userLocationSignal")
        public var userLocationSignal: Amazon.Ads.DSP.TargetingSettings.UserLocationSignal
        @Named("automatedTargetingTactic")
        public var automatedTargetingTactic: Amazon.Ads.DSP.TargetingSettings.AutomatedTargetingTactic?
        @Named("defaultAudienceTargetingMatchType")
        public var defaultAudienceTargetingMatchType: Amazon.Ads.DSP.TargetingSettings.DefaultAudienceTargetingMatchType?
        @Named("enableLanguageTargeting")
        public var enableLanguageTargeting: Bool?
        @Named("siteLanguage")
        public var siteLanguage: Amazon.Ads.DSP.TargetingSettings.SiteLanguage?
        @Named("tacticsConvertersExclusionType")
        public var tacticsConvertersExclusionType: Amazon.Ads.DSP.TargetingSettings.TacticsConvertersExclusionType?
        @Named("targetedPGDealId")
        public var targetedPgDealId: String?
        @Named("videoCompletionTier")
        public var videoCompletionTier: Amazon.Ads.DSP.TargetingSettings.VideoCompletionTier?

        public init(
            amazonViewability: Amazon.Ads.DSP.AmazonViewability,
            timeZoneType: Amazon.Ads.DSP.TargetingSettings.TimeZoneType,
            userLocationSignal: Amazon.Ads.DSP.TargetingSettings.UserLocationSignal,
            automatedTargetingTactic: Amazon.Ads.DSP.TargetingSettings.AutomatedTargetingTactic? = nil,
            defaultAudienceTargetingMatchType: Amazon.Ads.DSP.TargetingSettings.DefaultAudienceTargetingMatchType? = nil,
            enableLanguageTargeting: Bool? = nil,
            siteLanguage: Amazon.Ads.DSP.TargetingSettings.SiteLanguage? = nil,
            tacticsConvertersExclusionType: Amazon.Ads.DSP.TargetingSettings.TacticsConvertersExclusionType? = nil,
            targetedPgDealId: String? = nil,
            videoCompletionTier: Amazon.Ads.DSP.TargetingSettings.VideoCompletionTier? = nil
        ) {
            self.amazonViewability = amazonViewability
            self.timeZoneType = timeZoneType
            self.userLocationSignal = userLocationSignal
            self.automatedTargetingTactic = automatedTargetingTactic
            self.defaultAudienceTargetingMatchType = defaultAudienceTargetingMatchType
            self.enableLanguageTargeting = enableLanguageTargeting
            self.siteLanguage = siteLanguage
            self.tacticsConvertersExclusionType = tacticsConvertersExclusionType
            self.targetedPgDealId = targetedPgDealId
            self.videoCompletionTier = videoCompletionTier
        }
    }
}

extension Amazon.Ads.DSP.TargetingSettings.AutomatedTargetingTactic {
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

extension Amazon.Ads.DSP.TargetingSettings.DefaultAudienceTargetingMatchType {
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

extension Amazon.Ads.DSP.TargetingSettings.SiteLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AR": .ar
            case "BN": .bn
            case "CS": .cs
            case "DA": .da
            case "DE": .de
            case "EN": .en
            case "ES": .es
            case "FI": .fi
            case "FR": .fr
            case "GU": .gu
            case "HI": .hi
            case "IT": .it
            case "JA": .ja
            case "KN": .kn
            case "ML": .ml
            case "MR": .mr
            case "NL": .nl
            case "NO": .no
            case "OTHER": .other
            case "PA": .pa
            case "PL": .pl
            case "PT": .pt
            case "SV": .sv
            case "TA": .ta
            case "TE": .te
            case "TR": .tr
            case "ZH": .zh
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ar: "AR"
        case .bn: "BN"
        case .cs: "CS"
        case .da: "DA"
        case .de: "DE"
        case .en: "EN"
        case .es: "ES"
        case .fi: "FI"
        case .fr: "FR"
        case .gu: "GU"
        case .hi: "HI"
        case .it: "IT"
        case .ja: "JA"
        case .kn: "KN"
        case .ml: "ML"
        case .mr: "MR"
        case .nl: "NL"
        case .no: "NO"
        case .other: "OTHER"
        case .pa: "PA"
        case .pl: "PL"
        case .pt: "PT"
        case .sv: "SV"
        case .ta: "TA"
        case .te: "TE"
        case .tr: "TR"
        case .zh: "ZH"
        case .otherValue(let value): value
        }
    }
}

extension Amazon.Ads.DSP.TargetingSettings.TacticsConvertersExclusionType {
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

extension Amazon.Ads.DSP.TargetingSettings.TimeZoneType {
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

extension Amazon.Ads.DSP.TargetingSettings.UserLocationSignal {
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

extension Amazon.Ads.DSP.TargetingSettings.VideoCompletionTier {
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

extension Amazon.Ads.DSP.TargetingSettings {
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

extension Amazon.Ads.DSP.TargetingSettings {
    public enum DefaultAudienceTargetingMatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case similar
        case other(String)
    }
}

extension Amazon.Ads.DSP.TargetingSettings {
    public enum SiteLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ar
        case bn
        case cs
        case da
        case de
        case en
        case es
        case fi
        case fr
        case gu
        case hi
        case it
        case ja
        case kn
        case ml
        case mr
        case nl
        case no
        case other
        case pa
        case pl
        case pt
        case sv
        case ta
        case te
        case tr
        case zh
        case otherValue(String)
    }
}

extension Amazon.Ads.DSP.TargetingSettings {
    public enum TacticsConvertersExclusionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noExclusion
        case recentConverters
        case other(String)
    }
}

extension Amazon.Ads.DSP.TargetingSettings {
    public enum TimeZoneType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advertiserRegion
        case viewer
        case other(String)
    }
}

extension Amazon.Ads.DSP.TargetingSettings {
    public enum UserLocationSignal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case current
        case multipleSignals
        case other(String)
    }
}

extension Amazon.Ads.DSP.TargetingSettings {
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

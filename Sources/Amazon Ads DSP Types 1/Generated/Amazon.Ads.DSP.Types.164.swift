import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateIntegralAdScienceBrandSafety: Hashable, Sendable, JSON.Coded {
        @Named("excludeContent")
        public var excludeContent: Bool?
        @Named("iasBrandSafetyAdult")
        public var iasBrandSafetyAdult: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyAdult?
        @Named("iasBrandSafetyAlcohol")
        public var iasBrandSafetyAlcohol: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyAlcohol?
        @Named("iasBrandSafetyGambling")
        public var iasBrandSafetyGambling: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyGambling?
        @Named("iasBrandSafetyHateSpeech")
        public var iasBrandSafetyHateSpeech: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyHateSpeech?
        @Named("iasBrandSafetyIllegalDownloads")
        public var iasBrandSafetyIllegalDownloads: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyIllegalDownloads?
        @Named("iasBrandSafetyIllegalDrugs")
        public var iasBrandSafetyIllegalDrugs: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyIllegalDrugs?
        @Named("iasBrandSafetyOffensiveLanguage")
        public var iasBrandSafetyOffensiveLanguage: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyOffensiveLanguage?
        @Named("iasBrandSafetyViolence")
        public var iasBrandSafetyViolence: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyViolence?

        public init(
            excludeContent: Bool? = nil,
            iasBrandSafetyAdult: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyAdult? = nil,
            iasBrandSafetyAlcohol: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyAlcohol? = nil,
            iasBrandSafetyGambling: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyGambling? = nil,
            iasBrandSafetyHateSpeech: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyHateSpeech? = nil,
            iasBrandSafetyIllegalDownloads: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyIllegalDownloads? = nil,
            iasBrandSafetyIllegalDrugs: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyIllegalDrugs? = nil,
            iasBrandSafetyOffensiveLanguage: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyOffensiveLanguage? = nil,
            iasBrandSafetyViolence: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyViolence? = nil
        ) {
            self.excludeContent = excludeContent
            self.iasBrandSafetyAdult = iasBrandSafetyAdult
            self.iasBrandSafetyAlcohol = iasBrandSafetyAlcohol
            self.iasBrandSafetyGambling = iasBrandSafetyGambling
            self.iasBrandSafetyHateSpeech = iasBrandSafetyHateSpeech
            self.iasBrandSafetyIllegalDownloads = iasBrandSafetyIllegalDownloads
            self.iasBrandSafetyIllegalDrugs = iasBrandSafetyIllegalDrugs
            self.iasBrandSafetyOffensiveLanguage = iasBrandSafetyOffensiveLanguage
            self.iasBrandSafetyViolence = iasBrandSafetyViolence
        }
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyAdult {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK": .brandSafetyExcludeHighAndModerateRisk
            case "BRAND_SAFETY_EXCLUDE_HIGH_RISK": .brandSafetyExcludeHighRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .brandSafetyExcludeHighAndModerateRisk: "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK"
        case .brandSafetyExcludeHighRisk: "BRAND_SAFETY_EXCLUDE_HIGH_RISK"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyAlcohol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK": .brandSafetyExcludeHighAndModerateRisk
            case "BRAND_SAFETY_EXCLUDE_HIGH_RISK": .brandSafetyExcludeHighRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .brandSafetyExcludeHighAndModerateRisk: "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK"
        case .brandSafetyExcludeHighRisk: "BRAND_SAFETY_EXCLUDE_HIGH_RISK"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyGambling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK": .brandSafetyExcludeHighAndModerateRisk
            case "BRAND_SAFETY_EXCLUDE_HIGH_RISK": .brandSafetyExcludeHighRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .brandSafetyExcludeHighAndModerateRisk: "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK"
        case .brandSafetyExcludeHighRisk: "BRAND_SAFETY_EXCLUDE_HIGH_RISK"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyHateSpeech {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK": .brandSafetyExcludeHighAndModerateRisk
            case "BRAND_SAFETY_EXCLUDE_HIGH_RISK": .brandSafetyExcludeHighRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .brandSafetyExcludeHighAndModerateRisk: "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK"
        case .brandSafetyExcludeHighRisk: "BRAND_SAFETY_EXCLUDE_HIGH_RISK"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyIllegalDownloads {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK": .brandSafetyExcludeHighAndModerateRisk
            case "BRAND_SAFETY_EXCLUDE_HIGH_RISK": .brandSafetyExcludeHighRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .brandSafetyExcludeHighAndModerateRisk: "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK"
        case .brandSafetyExcludeHighRisk: "BRAND_SAFETY_EXCLUDE_HIGH_RISK"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyIllegalDrugs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK": .brandSafetyExcludeHighAndModerateRisk
            case "BRAND_SAFETY_EXCLUDE_HIGH_RISK": .brandSafetyExcludeHighRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .brandSafetyExcludeHighAndModerateRisk: "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK"
        case .brandSafetyExcludeHighRisk: "BRAND_SAFETY_EXCLUDE_HIGH_RISK"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyOffensiveLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK": .brandSafetyExcludeHighAndModerateRisk
            case "BRAND_SAFETY_EXCLUDE_HIGH_RISK": .brandSafetyExcludeHighRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .brandSafetyExcludeHighAndModerateRisk: "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK"
        case .brandSafetyExcludeHighRisk: "BRAND_SAFETY_EXCLUDE_HIGH_RISK"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety.IasBrandSafetyViolence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK": .brandSafetyExcludeHighAndModerateRisk
            case "BRAND_SAFETY_EXCLUDE_HIGH_RISK": .brandSafetyExcludeHighRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .brandSafetyExcludeHighAndModerateRisk: "BRAND_SAFETY_EXCLUDE_HIGH_AND_MODERATE_RISK"
        case .brandSafetyExcludeHighRisk: "BRAND_SAFETY_EXCLUDE_HIGH_RISK"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety {
    public enum IasBrandSafetyAdult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case brandSafetyExcludeHighAndModerateRisk
        case brandSafetyExcludeHighRisk
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety {
    public enum IasBrandSafetyAlcohol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case brandSafetyExcludeHighAndModerateRisk
        case brandSafetyExcludeHighRisk
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety {
    public enum IasBrandSafetyGambling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case brandSafetyExcludeHighAndModerateRisk
        case brandSafetyExcludeHighRisk
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety {
    public enum IasBrandSafetyHateSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case brandSafetyExcludeHighAndModerateRisk
        case brandSafetyExcludeHighRisk
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety {
    public enum IasBrandSafetyIllegalDownloads: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case brandSafetyExcludeHighAndModerateRisk
        case brandSafetyExcludeHighRisk
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety {
    public enum IasBrandSafetyIllegalDrugs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case brandSafetyExcludeHighAndModerateRisk
        case brandSafetyExcludeHighRisk
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety {
    public enum IasBrandSafetyOffensiveLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case brandSafetyExcludeHighAndModerateRisk
        case brandSafetyExcludeHighRisk
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety {
    public enum IasBrandSafetyViolence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case brandSafetyExcludeHighAndModerateRisk
        case brandSafetyExcludeHighRisk
        case other(String)
    }
}

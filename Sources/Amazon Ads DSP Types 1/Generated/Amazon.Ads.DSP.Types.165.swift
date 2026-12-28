import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateIntegralAdScienceViewability: Hashable, Sendable, JSON.Coded {
        public var standard: Amazon.Ads.DSP.CreateIntegralAdScienceViewability.Standard
        @Named("viewabilityTargeting")
        public var viewabilityTargeting: Amazon.Ads.DSP.CreateIntegralAdScienceViewability.ViewabilityTargeting?

        public init(standard: Amazon.Ads.DSP.CreateIntegralAdScienceViewability.Standard, viewabilityTargeting: Amazon.Ads.DSP.CreateIntegralAdScienceViewability.ViewabilityTargeting? = nil) {
            self.standard = standard
            self.viewabilityTargeting = viewabilityTargeting
        }
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceViewability.Standard {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUPM": .groupm
            case "MRC": .mrc
            case "NONE": .none
            case "PUBLICIS": .publicis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupm: "GROUPM"
        case .mrc: "MRC"
        case .none: "NONE"
        case .publicis: "PUBLICIS"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceViewability.ViewabilityTargeting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "VIEWABILITY_TIER_GT_40": .viewabilityTierGt40
            case "VIEWABILITY_TIER_GT_50": .viewabilityTierGt50
            case "VIEWABILITY_TIER_GT_60": .viewabilityTierGt60
            case "VIEWABILITY_TIER_GT_70": .viewabilityTierGt70
            case "VIEWABILITY_TIER_LT_40": .viewabilityTierLt40
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .viewabilityTierGt40: "VIEWABILITY_TIER_GT_40"
        case .viewabilityTierGt50: "VIEWABILITY_TIER_GT_50"
        case .viewabilityTierGt60: "VIEWABILITY_TIER_GT_60"
        case .viewabilityTierGt70: "VIEWABILITY_TIER_GT_70"
        case .viewabilityTierLt40: "VIEWABILITY_TIER_LT_40"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceViewability {
    public enum Standard: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupm
        case mrc
        case none
        case publicis
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateIntegralAdScienceViewability {
    public enum ViewabilityTargeting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case viewabilityTierGt40
        case viewabilityTierGt50
        case viewabilityTierGt60
        case viewabilityTierGt70
        case viewabilityTierLt40
        case other(String)
    }
}

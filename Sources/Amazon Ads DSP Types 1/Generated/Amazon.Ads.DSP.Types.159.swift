import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDoubleVerifyViewability: Hashable, Sendable, JSON.Coded {
        @Named("averageCompletionAndFullyViewableRateTargeting")
        public var averageCompletionAndFullyViewableRateTargeting: Amazon.Ads.DSP.CreateDoubleVerifyViewability.AverageCompletionAndFullyViewableRateTargeting?
        @Named("brandExposureViewabilityTargeting")
        public var brandExposureViewabilityTargeting: Amazon.Ads.DSP.CreateDoubleVerifyViewability.BrandExposureViewabilityTargeting?
        @Named("includeUnmeasurableImpressions")
        public var includeUnmeasurableImpressions: Bool?
        @Named("mrcViewabilityTargeting")
        public var mrcViewabilityTargeting: Amazon.Ads.DSP.CreateDoubleVerifyViewability.MrcViewabilityTargeting?

        public init(
            averageCompletionAndFullyViewableRateTargeting: Amazon.Ads.DSP.CreateDoubleVerifyViewability.AverageCompletionAndFullyViewableRateTargeting? = nil,
            brandExposureViewabilityTargeting: Amazon.Ads.DSP.CreateDoubleVerifyViewability.BrandExposureViewabilityTargeting? = nil,
            includeUnmeasurableImpressions: Bool? = nil,
            mrcViewabilityTargeting: Amazon.Ads.DSP.CreateDoubleVerifyViewability.MrcViewabilityTargeting? = nil
        ) {
            self.averageCompletionAndFullyViewableRateTargeting = averageCompletionAndFullyViewableRateTargeting
            self.brandExposureViewabilityTargeting = brandExposureViewabilityTargeting
            self.includeUnmeasurableImpressions = includeUnmeasurableImpressions
            self.mrcViewabilityTargeting = mrcViewabilityTargeting
        }
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyViewability.AverageCompletionAndFullyViewableRateTargeting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "AVG_COMPLETION_FULLY_VIEWABLE_GTE_10": .avgCompletionFullyViewableGte10
            case "AVG_COMPLETION_FULLY_VIEWABLE_GTE_20": .avgCompletionFullyViewableGte20
            case "AVG_COMPLETION_FULLY_VIEWABLE_GTE_25": .avgCompletionFullyViewableGte25
            case "AVG_COMPLETION_FULLY_VIEWABLE_GTE_30": .avgCompletionFullyViewableGte30
            case "AVG_COMPLETION_FULLY_VIEWABLE_GTE_35": .avgCompletionFullyViewableGte35
            case "AVG_COMPLETION_FULLY_VIEWABLE_GTE_40": .avgCompletionFullyViewableGte40
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .avgCompletionFullyViewableGte10: "AVG_COMPLETION_FULLY_VIEWABLE_GTE_10"
        case .avgCompletionFullyViewableGte20: "AVG_COMPLETION_FULLY_VIEWABLE_GTE_20"
        case .avgCompletionFullyViewableGte25: "AVG_COMPLETION_FULLY_VIEWABLE_GTE_25"
        case .avgCompletionFullyViewableGte30: "AVG_COMPLETION_FULLY_VIEWABLE_GTE_30"
        case .avgCompletionFullyViewableGte35: "AVG_COMPLETION_FULLY_VIEWABLE_GTE_35"
        case .avgCompletionFullyViewableGte40: "AVG_COMPLETION_FULLY_VIEWABLE_GTE_40"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyViewability.BrandExposureViewabilityTargeting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "BRAND_EXPOSURE_VIEWABILITY_GTE_10_SEC_AVG_DURATION": .brandExposureViewabilityGte10SecAvgDuration
            case "BRAND_EXPOSURE_VIEWABILITY_GTE_15_SEC_AVG_DURATION": .brandExposureViewabilityGte15SecAvgDuration
            case "BRAND_EXPOSURE_VIEWABILITY_GTE_5_SEC_AVG_DURATION": .brandExposureViewabilityGte5SecAvgDuration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .brandExposureViewabilityGte10SecAvgDuration: "BRAND_EXPOSURE_VIEWABILITY_GTE_10_SEC_AVG_DURATION"
        case .brandExposureViewabilityGte15SecAvgDuration: "BRAND_EXPOSURE_VIEWABILITY_GTE_15_SEC_AVG_DURATION"
        case .brandExposureViewabilityGte5SecAvgDuration: "BRAND_EXPOSURE_VIEWABILITY_GTE_5_SEC_AVG_DURATION"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyViewability.MrcViewabilityTargeting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "MRC_VIEWABILITY_GTE_30": .mrcViewabilityGte30
            case "MRC_VIEWABILITY_GTE_40": .mrcViewabilityGte40
            case "MRC_VIEWABILITY_GTE_50": .mrcViewabilityGte50
            case "MRC_VIEWABILITY_GTE_55": .mrcViewabilityGte55
            case "MRC_VIEWABILITY_GTE_60": .mrcViewabilityGte60
            case "MRC_VIEWABILITY_GTE_65": .mrcViewabilityGte65
            case "MRC_VIEWABILITY_GTE_70": .mrcViewabilityGte70
            case "MRC_VIEWABILITY_GTE_75": .mrcViewabilityGte75
            case "MRC_VIEWABILITY_GTE_80": .mrcViewabilityGte80
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .mrcViewabilityGte30: "MRC_VIEWABILITY_GTE_30"
        case .mrcViewabilityGte40: "MRC_VIEWABILITY_GTE_40"
        case .mrcViewabilityGte50: "MRC_VIEWABILITY_GTE_50"
        case .mrcViewabilityGte55: "MRC_VIEWABILITY_GTE_55"
        case .mrcViewabilityGte60: "MRC_VIEWABILITY_GTE_60"
        case .mrcViewabilityGte65: "MRC_VIEWABILITY_GTE_65"
        case .mrcViewabilityGte70: "MRC_VIEWABILITY_GTE_70"
        case .mrcViewabilityGte75: "MRC_VIEWABILITY_GTE_75"
        case .mrcViewabilityGte80: "MRC_VIEWABILITY_GTE_80"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyViewability {
    public enum AverageCompletionAndFullyViewableRateTargeting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case avgCompletionFullyViewableGte10
        case avgCompletionFullyViewableGte20
        case avgCompletionFullyViewableGte25
        case avgCompletionFullyViewableGte30
        case avgCompletionFullyViewableGte35
        case avgCompletionFullyViewableGte40
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyViewability {
    public enum BrandExposureViewabilityTargeting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case brandExposureViewabilityGte10SecAvgDuration
        case brandExposureViewabilityGte15SecAvgDuration
        case brandExposureViewabilityGte5SecAvgDuration
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyViewability {
    public enum MrcViewabilityTargeting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case mrcViewabilityGte30
        case mrcViewabilityGte40
        case mrcViewabilityGte50
        case mrcViewabilityGte55
        case mrcViewabilityGte60
        case mrcViewabilityGte65
        case mrcViewabilityGte70
        case mrcViewabilityGte75
        case mrcViewabilityGte80
        case other(String)
    }
}

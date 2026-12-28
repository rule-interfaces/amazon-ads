public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThirdPartyTarget: Hashable, Sendable, JSON.Coded {
        @Named("thirdPartyTargetDetails")
        public var thirdPartyTargetDetails: Amazon.Ads.DSP.CreateThirdPartyTargetDetails
        @Named("thirdPartyTargetType")
        public var thirdPartyTargetType: Amazon.Ads.DSP.CreateThirdPartyTarget.ThirdPartyTargetType

        public init(thirdPartyTargetDetails: Amazon.Ads.DSP.CreateThirdPartyTargetDetails, thirdPartyTargetType: Amazon.Ads.DSP.CreateThirdPartyTarget.ThirdPartyTargetType) {
            self.thirdPartyTargetDetails = thirdPartyTargetDetails
            self.thirdPartyTargetType = thirdPartyTargetType
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTarget.ThirdPartyTargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DOUBLE_VERIFY_AUTHENTIC_ATTENTION": .doubleVerifyAuthenticAttention
            case "DOUBLE_VERIFY_AUTHENTIC_BRAND_SAFETY": .doubleVerifyAuthenticBrandSafety
            case "DOUBLE_VERIFY_BRAND_SAFETY": .doubleVerifyBrandSafety
            case "DOUBLE_VERIFY_CUSTOM_CONTEXTUAL_SEGMENT_ID": .doubleVerifyCustomContextualSegmentId
            case "DOUBLE_VERIFY_FRAUD_INVALID_TRAFFIC": .doubleVerifyFraudInvalidTraffic
            case "DOUBLE_VERIFY_STANDARD_DISPLAY_BRAND_SAFETY": .doubleVerifyStandardDisplayBrandSafety
            case "DOUBLE_VERIFY_VIEWABILITY": .doubleVerifyViewability
            case "INTEGRAL_AD_SCIENCE_BRAND_SAFETY": .integralAdScienceBrandSafety
            case "INTEGRAL_AD_SCIENCE_CONTEXTUAL_AVOIDANCE": .integralAdScienceContextualAvoidance
            case "INTEGRAL_AD_SCIENCE_CONTEXTUAL_TARGETING": .integralAdScienceContextualTargeting
            case "INTEGRAL_AD_SCIENCE_FRAUD_INVALID_TRAFFIC": .integralAdScienceFraudInvalidTraffic
            case "INTEGRAL_AD_SCIENCE_QUALITY_SYNC": .integralAdScienceQualitySync
            case "INTEGRAL_AD_SCIENCE_VIEWABILITY": .integralAdScienceViewability
            case "NEWS_GUARD_BRAND_GUARD_MISINFORMATION_SAFETY": .newsGuardBrandGuardMisinformationSafety
            case "NEWS_GUARD_BRAND_GUARD_TRUSTED_NEWS_TARGETING": .newsGuardBrandGuardTrustedNewsTargeting
            case "PIXALATE_FRAUD_INVALID_TRAFFIC": .pixalateFraudInvalidTraffic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .doubleVerifyAuthenticAttention: "DOUBLE_VERIFY_AUTHENTIC_ATTENTION"
        case .doubleVerifyAuthenticBrandSafety: "DOUBLE_VERIFY_AUTHENTIC_BRAND_SAFETY"
        case .doubleVerifyBrandSafety: "DOUBLE_VERIFY_BRAND_SAFETY"
        case .doubleVerifyCustomContextualSegmentId: "DOUBLE_VERIFY_CUSTOM_CONTEXTUAL_SEGMENT_ID"
        case .doubleVerifyFraudInvalidTraffic: "DOUBLE_VERIFY_FRAUD_INVALID_TRAFFIC"
        case .doubleVerifyStandardDisplayBrandSafety: "DOUBLE_VERIFY_STANDARD_DISPLAY_BRAND_SAFETY"
        case .doubleVerifyViewability: "DOUBLE_VERIFY_VIEWABILITY"
        case .integralAdScienceBrandSafety: "INTEGRAL_AD_SCIENCE_BRAND_SAFETY"
        case .integralAdScienceContextualAvoidance: "INTEGRAL_AD_SCIENCE_CONTEXTUAL_AVOIDANCE"
        case .integralAdScienceContextualTargeting: "INTEGRAL_AD_SCIENCE_CONTEXTUAL_TARGETING"
        case .integralAdScienceFraudInvalidTraffic: "INTEGRAL_AD_SCIENCE_FRAUD_INVALID_TRAFFIC"
        case .integralAdScienceQualitySync: "INTEGRAL_AD_SCIENCE_QUALITY_SYNC"
        case .integralAdScienceViewability: "INTEGRAL_AD_SCIENCE_VIEWABILITY"
        case .newsGuardBrandGuardMisinformationSafety: "NEWS_GUARD_BRAND_GUARD_MISINFORMATION_SAFETY"
        case .newsGuardBrandGuardTrustedNewsTargeting: "NEWS_GUARD_BRAND_GUARD_TRUSTED_NEWS_TARGETING"
        case .pixalateFraudInvalidTraffic: "PIXALATE_FRAUD_INVALID_TRAFFIC"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTarget {
    public enum ThirdPartyTargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case doubleVerifyAuthenticAttention
        case doubleVerifyAuthenticBrandSafety
        case doubleVerifyBrandSafety
        case doubleVerifyCustomContextualSegmentId
        case doubleVerifyFraudInvalidTraffic
        case doubleVerifyStandardDisplayBrandSafety
        case doubleVerifyViewability
        case integralAdScienceBrandSafety
        case integralAdScienceContextualAvoidance
        case integralAdScienceContextualTargeting
        case integralAdScienceFraudInvalidTraffic
        case integralAdScienceQualitySync
        case integralAdScienceViewability
        case newsGuardBrandGuardMisinformationSafety
        case newsGuardBrandGuardTrustedNewsTargeting
        case pixalateFraudInvalidTraffic
        case other(String)
    }
}

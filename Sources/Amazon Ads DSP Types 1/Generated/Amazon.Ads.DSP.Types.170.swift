import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateNewsGuardBrandGuardTrustedNewsTargeting: Hashable, Sendable, JSON.Coded {
        @Named("targetingList")
        public var targetingList: [Amazon.Ads.DSP.CreateNewsGuardBrandGuardTrustedNewsTargeting.TargetingList]?

        public init(targetingList: [Amazon.Ads.DSP.CreateNewsGuardBrandGuardTrustedNewsTargeting.TargetingList]? = nil) {
            self.targetingList = targetingList
        }
    }
}

extension Amazon.Ads.DSP.CreateNewsGuardBrandGuardTrustedNewsTargeting.TargetingList {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASIC_INCLUDE": .basicInclude
            case "BUSINESS_INCLUDE": .businessInclude
            case "COMMUNITY_INCLUDE": .communityInclude
            case "HEALTH_INCLUDE": .healthInclude
            case "HIGH_INCLUDE": .highInclude
            case "LIFESTYLE_INCLUDE": .lifestyleInclude
            case "LOCAL_INCLUDE": .localInclude
            case "MAX_INCLUDE": .maxInclude
            case "POLITICS_INCLUDE": .politicsInclude
            case "TECH_INCLUDE": .techInclude
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicInclude: "BASIC_INCLUDE"
        case .businessInclude: "BUSINESS_INCLUDE"
        case .communityInclude: "COMMUNITY_INCLUDE"
        case .healthInclude: "HEALTH_INCLUDE"
        case .highInclude: "HIGH_INCLUDE"
        case .lifestyleInclude: "LIFESTYLE_INCLUDE"
        case .localInclude: "LOCAL_INCLUDE"
        case .maxInclude: "MAX_INCLUDE"
        case .politicsInclude: "POLITICS_INCLUDE"
        case .techInclude: "TECH_INCLUDE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateNewsGuardBrandGuardTrustedNewsTargeting {
    public enum TargetingList: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicInclude
        case businessInclude
        case communityInclude
        case healthInclude
        case highInclude
        case lifestyleInclude
        case localInclude
        case maxInclude
        case politicsInclude
        case techInclude
        case other(String)
    }
}

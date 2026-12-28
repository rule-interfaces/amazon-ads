import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFee: Hashable, Sendable, JSON.Coded {
        @Named("addToBudgetSpentAmount")
        public var addToBudgetSpentAmount: Bool
        @Named("feeType")
        public var feeType: Amazon.Ads.DSP.CreateFee.FeeType
        @Named("feeValue")
        public var feeValue: Double
        @Named("thirdPartyProvider")
        public var thirdPartyProvider: Amazon.Ads.DSP.CreateFee.ThirdPartyProvider

        public init(addToBudgetSpentAmount: Bool, feeType: Amazon.Ads.DSP.CreateFee.FeeType, feeValue: Double, thirdPartyProvider: Amazon.Ads.DSP.CreateFee.ThirdPartyProvider) {
            self.addToBudgetSpentAmount = addToBudgetSpentAmount
            self.feeType = feeType
            self.feeValue = feeValue
            self.thirdPartyProvider = thirdPartyProvider
        }
    }
}

extension Amazon.Ads.DSP.CreateFee.FeeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON_AUDIENCE": .amazonAudience
            case "AMAZON_DSP": .amazonDsp
            case "MANAGED_SERVICE_FEE": .managedServiceFee
            case "OMNICHANNEL_METRICS": .omnichannelMetrics
            case "THIRD_PARTY_APPLIED": .thirdPartyApplied
            case "THIRD_PARTY_AUDIENCE": .thirdPartyAudience
            case "THIRD_PARTY_TARGETING": .thirdPartyTargeting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazonAudience: "AMAZON_AUDIENCE"
        case .amazonDsp: "AMAZON_DSP"
        case .managedServiceFee: "MANAGED_SERVICE_FEE"
        case .omnichannelMetrics: "OMNICHANNEL_METRICS"
        case .thirdPartyApplied: "THIRD_PARTY_APPLIED"
        case .thirdPartyAudience: "THIRD_PARTY_AUDIENCE"
        case .thirdPartyTargeting: "THIRD_PARTY_TARGETING"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateFee.ThirdPartyProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COM_SCORE": .comScore
            case "CPM_1": .cpm1
            case "CPM_2": .cpm2
            case "CPM_3": .cpm3
            case "DOUBLE_CLICK_CAMPAIGN_MANAGER": .doubleClickCampaignManager
            case "DOUBLE_VERIFY": .doubleVerify
            case "INTEGRAL_AD_SCIENCE": .integralAdScience
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comScore: "COM_SCORE"
        case .cpm1: "CPM_1"
        case .cpm2: "CPM_2"
        case .cpm3: "CPM_3"
        case .doubleClickCampaignManager: "DOUBLE_CLICK_CAMPAIGN_MANAGER"
        case .doubleVerify: "DOUBLE_VERIFY"
        case .integralAdScience: "INTEGRAL_AD_SCIENCE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateFee {
    public enum FeeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonAudience
        case amazonDsp
        case managedServiceFee
        case omnichannelMetrics
        case thirdPartyApplied
        case thirdPartyAudience
        case thirdPartyTargeting
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateFee {
    public enum ThirdPartyProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comScore
        case cpm1
        case cpm2
        case cpm3
        case doubleClickCampaignManager
        case doubleVerify
        case integralAdScience
        case other(String)
    }
}

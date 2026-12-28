import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCampaignFee: Hashable, Sendable, JSON.Coded {
        @Named("feeType")
        public let feeType: Amazon.Ads.DSP.CreateCampaignFee.FeeType
        @Named("feeValue")
        public var feeValue: Double
        @Named("feeValueType")
        public let feeValueType: Amazon.Ads.DSP.CreateCampaignFee.FeeValueType

        public init(feeValue: Double) {
            self.feeValue = feeValue
            self.feeType = .agency
            self.feeValueType = .percentageOfBudget
        }

        private init(feeType: Amazon.Ads.DSP.CreateCampaignFee.FeeType, feeValue: Double, feeValueType: Amazon.Ads.DSP.CreateCampaignFee.FeeValueType) {
            self.feeType = feeType
            self.feeValue = feeValue
            self.feeValueType = feeValueType
        }
    }
}

extension Amazon.Ads.DSP.CreateCampaignFee.FeeType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.CreateCampaignFee.FeeValueType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.CreateCampaignFee {
    public enum FeeType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agency = "AGENCY"
    }
}

extension Amazon.Ads.DSP.CreateCampaignFee {
    public enum FeeValueType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case percentageOfBudget = "PERCENTAGE_OF_BUDGET"
    }
}

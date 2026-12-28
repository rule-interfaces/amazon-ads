public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentSpendMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        @Named("commitmentSpend")
        public var commitmentSpend: Amazon.Ads.DSP.CommitmentSpend
        public var index: Int32

        public init(commitmentSpend: Amazon.Ads.DSP.CommitmentSpend, index: Int32) {
            self.commitmentSpend = commitmentSpend
            self.index = index
        }
    }
}

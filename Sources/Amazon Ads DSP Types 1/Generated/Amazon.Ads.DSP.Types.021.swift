import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentSpendIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("commitmentId")
        public var commitmentId: String
        @Named("spendDimension")
        public var spendDimension: Amazon.Ads.DSP.SpendDimension?

        public init(commitmentId: String, spendDimension: Amazon.Ads.DSP.SpendDimension? = nil) {
            self.commitmentId = commitmentId
            self.spendDimension = spendDimension
        }
    }
}

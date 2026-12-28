public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IneligibleAutomatedTargetingTactic: Hashable, Sendable, JSON.Coded {
        @Named("tacticKey")
        public var tacticKey: Amazon.Ads.DSP.TacticKey
        public var reasons: [Amazon.Ads.DSP.IneligibleAutomatedTargetingTacticReason]?

        public init(tacticKey: Amazon.Ads.DSP.TacticKey, reasons: [Amazon.Ads.DSP.IneligibleAutomatedTargetingTacticReason]? = nil) {
            self.tacticKey = tacticKey
            self.reasons = reasons
        }
    }
}

public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetaryBudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudget")
        public var monetaryBudget: Amazon.Ads.DSP.MonetaryBudget?

        public init(monetaryBudget: Amazon.Ads.DSP.MonetaryBudget? = nil) {
            self.monetaryBudget = monetaryBudget
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMonetaryBudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudget")
        public var monetaryBudget: Amazon.Ads.DSP.CreateMonetaryBudget?

        public init(monetaryBudget: Amazon.Ads.DSP.CreateMonetaryBudget? = nil) {
            self.monetaryBudget = monetaryBudget
        }
    }
}

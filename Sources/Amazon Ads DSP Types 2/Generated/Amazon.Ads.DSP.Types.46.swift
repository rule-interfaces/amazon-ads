public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForecastFlightBudget: Hashable, Sendable, JSON.Coded {
        @Named("budgetValue")
        public var budgetValue: Amazon.Ads.DSP.ForecastFlightBudget.BudgetValue

        public init(budgetValue: Amazon.Ads.DSP.ForecastFlightBudget.BudgetValue) {
            self.budgetValue = budgetValue
        }
    }
}

extension Amazon.Ads.DSP.ForecastFlightBudget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudgetValue")
        public var monetaryBudgetValue: Amazon.Ads.DSP.MonetaryBudgetValue

        public init(monetaryBudgetValue: Amazon.Ads.DSP.MonetaryBudgetValue) {
            self.monetaryBudgetValue = monetaryBudgetValue
        }
    }
}

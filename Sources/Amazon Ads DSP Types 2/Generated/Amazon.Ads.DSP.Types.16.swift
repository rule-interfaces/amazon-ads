public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlightBudget: Hashable, Sendable, JSON.Coded {
        @Named("budgetType")
        public let budgetType: Amazon.Ads.DSP.CreateFlightBudget.BudgetType
        @Named("budgetValue")
        public var budgetValue: Amazon.Ads.DSP.CreateFlightBudget.BudgetValue

        public init(budgetValue: Amazon.Ads.DSP.CreateFlightBudget.BudgetValue) {
            self.budgetValue = budgetValue
            self.budgetType = .monetary
        }

        private init(budgetType: Amazon.Ads.DSP.CreateFlightBudget.BudgetType, budgetValue: Amazon.Ads.DSP.CreateFlightBudget.BudgetValue) {
            self.budgetType = budgetType
            self.budgetValue = budgetValue
        }
    }
}

extension Amazon.Ads.DSP.CreateFlightBudget.BudgetType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.CreateFlightBudget {
    public enum BudgetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monetary = "MONETARY"
    }
}

extension Amazon.Ads.DSP.CreateFlightBudget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudgetValue")
        public var monetaryBudgetValue: Amazon.Ads.DSP.CreateMonetaryBudgetValue

        public init(monetaryBudgetValue: Amazon.Ads.DSP.CreateMonetaryBudgetValue) {
            self.monetaryBudgetValue = monetaryBudgetValue
        }
    }
}

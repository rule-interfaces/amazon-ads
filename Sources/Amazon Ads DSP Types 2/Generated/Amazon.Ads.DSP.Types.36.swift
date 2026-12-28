public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlightBudget: Hashable, Sendable, JSON.Coded {
        @Named("budgetType")
        public let budgetType: Amazon.Ads.DSP.FlightBudget.BudgetType
        @Named("budgetValue")
        public var budgetValue: Amazon.Ads.DSP.FlightBudget.BudgetValue

        public init(budgetValue: Amazon.Ads.DSP.FlightBudget.BudgetValue) {
            self.budgetValue = budgetValue
            self.budgetType = .monetary
        }

        private init(budgetType: Amazon.Ads.DSP.FlightBudget.BudgetType, budgetValue: Amazon.Ads.DSP.FlightBudget.BudgetValue) {
            self.budgetType = budgetType
            self.budgetValue = budgetValue
        }
    }
}

extension Amazon.Ads.DSP.FlightBudget.BudgetType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.FlightBudget {
    public enum BudgetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monetary = "MONETARY"
    }
}

extension Amazon.Ads.DSP.FlightBudget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudgetValue")
        public var monetaryBudgetValue: Amazon.Ads.DSP.MonetaryBudgetValue

        public init(monetaryBudgetValue: Amazon.Ads.DSP.MonetaryBudgetValue) {
            self.monetaryBudgetValue = monetaryBudgetValue
        }
    }
}

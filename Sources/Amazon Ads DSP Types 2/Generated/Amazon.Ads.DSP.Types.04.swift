public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBudget: Hashable, Sendable, JSON.Coded {
        @Named("budgetType")
        public let budgetType: Amazon.Ads.DSP.CreateBudget.BudgetType
        @Named("budgetValue")
        public var budgetValue: Amazon.Ads.DSP.CreateBudget.BudgetValue
        @Named("recurrenceTimePeriod")
        public var recurrenceTimePeriod: Amazon.Ads.DSP.CreateBudget.RecurrenceTimePeriod

        public init(budgetValue: Amazon.Ads.DSP.CreateBudget.BudgetValue, recurrenceTimePeriod: Amazon.Ads.DSP.CreateBudget.RecurrenceTimePeriod) {
            self.budgetValue = budgetValue
            self.recurrenceTimePeriod = recurrenceTimePeriod
            self.budgetType = .monetary
        }

        private init(budgetType: Amazon.Ads.DSP.CreateBudget.BudgetType, budgetValue: Amazon.Ads.DSP.CreateBudget.BudgetValue, recurrenceTimePeriod: Amazon.Ads.DSP.CreateBudget.RecurrenceTimePeriod) {
            self.budgetType = budgetType
            self.budgetValue = budgetValue
            self.recurrenceTimePeriod = recurrenceTimePeriod
        }
    }
}

extension Amazon.Ads.DSP.CreateBudget.BudgetType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.CreateBudget.RecurrenceTimePeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAILY": .daily
            case "LIFETIME": .lifetime
            case "MONTHLY": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "DAILY"
        case .lifetime: "LIFETIME"
        case .monthly: "MONTHLY"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateBudget {
    public enum BudgetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monetary = "MONETARY"
    }
}

extension Amazon.Ads.DSP.CreateBudget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudgetValue")
        public var monetaryBudgetValue: Amazon.Ads.DSP.CreateMonetaryBudgetValue

        public init(monetaryBudgetValue: Amazon.Ads.DSP.CreateMonetaryBudgetValue) {
            self.monetaryBudgetValue = monetaryBudgetValue
        }
    }
}

extension Amazon.Ads.DSP.CreateBudget {
    public enum RecurrenceTimePeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case lifetime
        case monthly
        case other(String)
    }
}

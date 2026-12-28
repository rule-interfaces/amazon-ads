public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget: Hashable, Sendable, JSON.Coded {
        @Named("budgetType")
        public let budgetType: Amazon.Ads.DSP.Budget.BudgetType
        @Named("budgetValue")
        public var budgetValue: Amazon.Ads.DSP.Budget.BudgetValue
        @Named("recurrenceTimePeriod")
        public var recurrenceTimePeriod: Amazon.Ads.DSP.Budget.RecurrenceTimePeriod

        public init(budgetValue: Amazon.Ads.DSP.Budget.BudgetValue, recurrenceTimePeriod: Amazon.Ads.DSP.Budget.RecurrenceTimePeriod) {
            self.budgetValue = budgetValue
            self.recurrenceTimePeriod = recurrenceTimePeriod
            self.budgetType = .monetary
        }

        private init(budgetType: Amazon.Ads.DSP.Budget.BudgetType, budgetValue: Amazon.Ads.DSP.Budget.BudgetValue, recurrenceTimePeriod: Amazon.Ads.DSP.Budget.RecurrenceTimePeriod) {
            self.budgetType = budgetType
            self.budgetValue = budgetValue
            self.recurrenceTimePeriod = recurrenceTimePeriod
        }
    }
}

extension Amazon.Ads.DSP.Budget.BudgetType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.Budget.RecurrenceTimePeriod {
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

extension Amazon.Ads.DSP.Budget {
    public enum BudgetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monetary = "MONETARY"
    }
}

extension Amazon.Ads.DSP.Budget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudgetValue")
        public var monetaryBudgetValue: Amazon.Ads.DSP.MonetaryBudgetValue

        public init(monetaryBudgetValue: Amazon.Ads.DSP.MonetaryBudgetValue) {
            self.monetaryBudgetValue = monetaryBudgetValue
        }
    }
}

extension Amazon.Ads.DSP.Budget {
    public enum RecurrenceTimePeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case lifetime
        case monthly
        case other(String)
    }
}

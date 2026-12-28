import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget: Hashable, Sendable, JSON.Coded {
        @Named("budgetType")
        public let budgetType: Amazon.Ads.Sponsored.Products.Global.Budget.BudgetType
        @Named("budgetValue")
        public var budgetValue: Amazon.Ads.Sponsored.Products.Global.Budget.BudgetValue
        @Named("recurrenceTimePeriod")
        public let recurrenceTimePeriod: Amazon.Ads.Sponsored.Products.Global.Budget.RecurrenceTimePeriod

        public init(budgetValue: Amazon.Ads.Sponsored.Products.Global.Budget.BudgetValue) {
            self.budgetValue = budgetValue
            self.budgetType = .monetary
            self.recurrenceTimePeriod = .daily
        }

        private init(
            budgetType: Amazon.Ads.Sponsored.Products.Global.Budget.BudgetType,
            budgetValue: Amazon.Ads.Sponsored.Products.Global.Budget.BudgetValue,
            recurrenceTimePeriod: Amazon.Ads.Sponsored.Products.Global.Budget.RecurrenceTimePeriod
        ) {
            self.budgetType = budgetType
            self.budgetValue = budgetValue
            self.recurrenceTimePeriod = recurrenceTimePeriod
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Budget.BudgetType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.Budget.RecurrenceTimePeriod {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.Budget {
    public enum BudgetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monetary = "MONETARY"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Budget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudgetValue")
        public var monetaryBudgetValue: Amazon.Ads.Sponsored.Products.Global.MonetaryBudgetValue

        public init(monetaryBudgetValue: Amazon.Ads.Sponsored.Products.Global.MonetaryBudgetValue) {
            self.monetaryBudgetValue = monetaryBudgetValue
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Budget {
    public enum RecurrenceTimePeriod: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case daily = "DAILY"
    }
}

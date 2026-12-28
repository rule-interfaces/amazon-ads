import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBudget: Hashable, Sendable, JSON.Coded {
        @Named("budgetType")
        public let budgetType: Amazon.Ads.Sponsored.Products.Global.CreateBudget.BudgetType
        @Named("budgetValue")
        public var budgetValue: Amazon.Ads.Sponsored.Products.Global.CreateBudget.BudgetValue
        @Named("recurrenceTimePeriod")
        public let recurrenceTimePeriod: Amazon.Ads.Sponsored.Products.Global.CreateBudget.RecurrenceTimePeriod

        public init(budgetValue: Amazon.Ads.Sponsored.Products.Global.CreateBudget.BudgetValue) {
            self.budgetValue = budgetValue
            self.budgetType = .monetary
            self.recurrenceTimePeriod = .daily
        }

        private init(
            budgetType: Amazon.Ads.Sponsored.Products.Global.CreateBudget.BudgetType,
            budgetValue: Amazon.Ads.Sponsored.Products.Global.CreateBudget.BudgetValue,
            recurrenceTimePeriod: Amazon.Ads.Sponsored.Products.Global.CreateBudget.RecurrenceTimePeriod
        ) {
            self.budgetType = budgetType
            self.budgetValue = budgetValue
            self.recurrenceTimePeriod = recurrenceTimePeriod
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateBudget.BudgetType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateBudget.RecurrenceTimePeriod {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateBudget {
    public enum BudgetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monetary = "MONETARY"
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateBudget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudgetValue")
        public var monetaryBudgetValue: Amazon.Ads.Sponsored.Products.Global.CreateMonetaryBudgetValue

        public init(monetaryBudgetValue: Amazon.Ads.Sponsored.Products.Global.CreateMonetaryBudgetValue) {
            self.monetaryBudgetValue = monetaryBudgetValue
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateBudget {
    public enum RecurrenceTimePeriod: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case daily = "DAILY"
    }
}

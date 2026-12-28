import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBudget: Hashable, Sendable, JSON.Coded {
        @Named("budgetType")
        public let budgetType: Amazon.Ads.Sponsored.Products.CreateBudget.BudgetType
        @Named("budgetValue")
        public var budgetValue: Amazon.Ads.Sponsored.Products.CreateBudget.BudgetValue
        @Named("recurrenceTimePeriod")
        public let recurrenceTimePeriod: Amazon.Ads.Sponsored.Products.CreateBudget.RecurrenceTimePeriod

        public init(budgetValue: Amazon.Ads.Sponsored.Products.CreateBudget.BudgetValue) {
            self.budgetValue = budgetValue
            self.budgetType = .monetary
            self.recurrenceTimePeriod = .daily
        }

        private init(
            budgetType: Amazon.Ads.Sponsored.Products.CreateBudget.BudgetType,
            budgetValue: Amazon.Ads.Sponsored.Products.CreateBudget.BudgetValue,
            recurrenceTimePeriod: Amazon.Ads.Sponsored.Products.CreateBudget.RecurrenceTimePeriod
        ) {
            self.budgetType = budgetType
            self.budgetValue = budgetValue
            self.recurrenceTimePeriod = recurrenceTimePeriod
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateBudget.BudgetType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.CreateBudget.RecurrenceTimePeriod {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.CreateBudget {
    public enum BudgetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monetary = "MONETARY"
    }
}

extension Amazon.Ads.Sponsored.Products.CreateBudget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudgetValue")
        public var monetaryBudgetValue: Amazon.Ads.Sponsored.Products.CreateMonetaryBudgetValue

        public init(monetaryBudgetValue: Amazon.Ads.Sponsored.Products.CreateMonetaryBudgetValue) {
            self.monetaryBudgetValue = monetaryBudgetValue
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateBudget {
    public enum RecurrenceTimePeriod: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case daily = "DAILY"
    }
}

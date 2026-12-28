import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBudget: Hashable, Sendable, JSON.Coded {
        @Named("budgetType")
        public let budgetType: Amazon.Ads.Sponsored.Brands.CreateBudget.BudgetType
        @Named("budgetValue")
        public var budgetValue: Amazon.Ads.Sponsored.Brands.CreateBudget.BudgetValue
        @Named("recurrenceTimePeriod")
        public var recurrenceTimePeriod: Amazon.Ads.Sponsored.Brands.CreateBudget.RecurrenceTimePeriod

        public init(budgetValue: Amazon.Ads.Sponsored.Brands.CreateBudget.BudgetValue, recurrenceTimePeriod: Amazon.Ads.Sponsored.Brands.CreateBudget.RecurrenceTimePeriod) {
            self.budgetValue = budgetValue
            self.recurrenceTimePeriod = recurrenceTimePeriod
            self.budgetType = .monetary
        }

        private init(
            budgetType: Amazon.Ads.Sponsored.Brands.CreateBudget.BudgetType,
            budgetValue: Amazon.Ads.Sponsored.Brands.CreateBudget.BudgetValue,
            recurrenceTimePeriod: Amazon.Ads.Sponsored.Brands.CreateBudget.RecurrenceTimePeriod
        ) {
            self.budgetType = budgetType
            self.budgetValue = budgetValue
            self.recurrenceTimePeriod = recurrenceTimePeriod
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateBudget.BudgetType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.CreateBudget.RecurrenceTimePeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAILY": .daily
            case "LIFETIME": .lifetime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "DAILY"
        case .lifetime: "LIFETIME"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateBudget {
    public enum BudgetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monetary = "MONETARY"
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateBudget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetValue: Hashable, Sendable, JSON.Coded {
        @Named("monetaryBudgetValue")
        public var monetaryBudgetValue: Amazon.Ads.Sponsored.Brands.CreateMonetaryBudgetValue

        public init(monetaryBudgetValue: Amazon.Ads.Sponsored.Brands.CreateMonetaryBudgetValue) {
            self.monetaryBudgetValue = monetaryBudgetValue
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateBudget {
    public enum RecurrenceTimePeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case lifetime
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAdGroupBudgetSettings: Hashable, Sendable, JSON.Coded {
        @Named("budgetAllocation")
        public var budgetAllocation: Amazon.Ads.DSP.UpdateAdGroupBudgetSettings.BudgetAllocation?
        @Named("dailyMinSpendValue")
        public var dailyMinSpendValue: Double?

        public init(budgetAllocation: Amazon.Ads.DSP.UpdateAdGroupBudgetSettings.BudgetAllocation? = nil, dailyMinSpendValue: Double? = nil) {
            self.budgetAllocation = budgetAllocation
            self.dailyMinSpendValue = dailyMinSpendValue
        }
    }
}

extension Amazon.Ads.DSP.UpdateAdGroupBudgetSettings.BudgetAllocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.UpdateAdGroupBudgetSettings {
    public enum BudgetAllocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}

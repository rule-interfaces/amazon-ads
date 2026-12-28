import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBudgetSettings: Hashable, Sendable, JSON.Coded {
        @Named("budgetAllocation")
        public var budgetAllocation: Amazon.Ads.DSP.CreateBudgetSettings.BudgetAllocation?
        @Named("flightBudgetRolloverStrategy")
        public var flightBudgetRolloverStrategy: Amazon.Ads.DSP.CreateBudgetSettings.FlightBudgetRolloverStrategy?

        public init(
            budgetAllocation: Amazon.Ads.DSP.CreateBudgetSettings.BudgetAllocation? = nil,
            flightBudgetRolloverStrategy: Amazon.Ads.DSP.CreateBudgetSettings.FlightBudgetRolloverStrategy? = nil
        ) {
            self.budgetAllocation = budgetAllocation
            self.flightBudgetRolloverStrategy = flightBudgetRolloverStrategy
        }
    }
}

extension Amazon.Ads.DSP.CreateBudgetSettings.BudgetAllocation {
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

extension Amazon.Ads.DSP.CreateBudgetSettings.FlightBudgetRolloverStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUMULATIVE_BUDGET_ROLLOVER": .cumulativeBudgetRollover
            case "NO_ROLLOVER": .noRollover
            case "PRIOR_BUDGET_ROLLOVER": .priorBudgetRollover
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cumulativeBudgetRollover: "CUMULATIVE_BUDGET_ROLLOVER"
        case .noRollover: "NO_ROLLOVER"
        case .priorBudgetRollover: "PRIOR_BUDGET_ROLLOVER"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateBudgetSettings {
    public enum BudgetAllocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateBudgetSettings {
    public enum FlightBudgetRolloverStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cumulativeBudgetRollover
        case noRollover
        case priorBudgetRollover
        case other(String)
    }
}

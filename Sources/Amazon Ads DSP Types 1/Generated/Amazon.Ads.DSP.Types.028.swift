import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOptimization: Hashable, Sendable, JSON.Coded {
        @Named("bidStrategy")
        public var bidStrategy: Amazon.Ads.DSP.CreateOptimization.BidStrategy
        @Named("budgetSettings")
        public var budgetSettings: Amazon.Ads.DSP.CreateAdGroupBudgetSettings?

        public init(bidStrategy: Amazon.Ads.DSP.CreateOptimization.BidStrategy, budgetSettings: Amazon.Ads.DSP.CreateAdGroupBudgetSettings? = nil) {
            self.bidStrategy = bidStrategy
            self.budgetSettings = budgetSettings
        }
    }
}

extension Amazon.Ads.DSP.CreateOptimization.BidStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRIORITIZE_KPI_TARGET": .prioritizeKpiTarget
            case "SPEND_BUDGET_IN_FULL": .spendBudgetInFull
            case "USE_CAMPAIGN_STRATEGY": .useCampaignStrategy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prioritizeKpiTarget: "PRIORITIZE_KPI_TARGET"
        case .spendBudgetInFull: "SPEND_BUDGET_IN_FULL"
        case .useCampaignStrategy: "USE_CAMPAIGN_STRATEGY"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateOptimization {
    public enum BidStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prioritizeKpiTarget
        case spendBudgetInFull
        case useCampaignStrategy
        case other(String)
    }
}

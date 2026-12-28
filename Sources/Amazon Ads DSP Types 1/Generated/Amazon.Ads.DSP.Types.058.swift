import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBidSettings: Hashable, Sendable, JSON.Coded {
        @Named("bidStrategy")
        public var bidStrategy: Amazon.Ads.DSP.UpdateBidSettings.BidStrategy?

        public init(bidStrategy: Amazon.Ads.DSP.UpdateBidSettings.BidStrategy? = nil) {
            self.bidStrategy = bidStrategy
        }
    }
}

extension Amazon.Ads.DSP.UpdateBidSettings.BidStrategy {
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

extension Amazon.Ads.DSP.UpdateBidSettings {
    public enum BidStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prioritizeKpiTarget
        case spendBudgetInFull
        case useCampaignStrategy
        case other(String)
    }
}

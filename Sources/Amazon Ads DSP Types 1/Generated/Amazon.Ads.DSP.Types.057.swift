import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignOptimizations: Hashable, Sendable, JSON.Coded {
        @Named("bidSettings")
        public var bidSettings: Amazon.Ads.DSP.BidSettings
        @Named("budgetSettings")
        public var budgetSettings: Amazon.Ads.DSP.BudgetSettings?
        @Named("goalSettings")
        public var goalSettings: Amazon.Ads.DSP.GoalSettings?
        @Named("primaryInventoryTypes")
        public var primaryInventoryTypes: [Amazon.Ads.DSP.CampaignOptimizations.PrimaryInventoryTypes]?

        public init(
            bidSettings: Amazon.Ads.DSP.BidSettings,
            budgetSettings: Amazon.Ads.DSP.BudgetSettings? = nil,
            goalSettings: Amazon.Ads.DSP.GoalSettings? = nil,
            primaryInventoryTypes: [Amazon.Ads.DSP.CampaignOptimizations.PrimaryInventoryTypes]? = nil
        ) {
            self.bidSettings = bidSettings
            self.budgetSettings = budgetSettings
            self.goalSettings = goalSettings
            self.primaryInventoryTypes = primaryInventoryTypes
        }
    }
}

extension Amazon.Ads.DSP.CampaignOptimizations.PrimaryInventoryTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUDIO": .audio
            case "DISPLAY": .display
            case "VIDEO_OLV": .videoOlv
            case "VIDEO_STV": .videoStv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audio: "AUDIO"
        case .display: "DISPLAY"
        case .videoOlv: "VIDEO_OLV"
        case .videoStv: "VIDEO_STV"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CampaignOptimizations {
    public enum PrimaryInventoryTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audio
        case display
        case videoOlv
        case videoStv
        case other(String)
    }
}

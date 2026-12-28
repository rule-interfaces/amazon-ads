import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBudgetSettings: Hashable, Sendable, JSON.Coded {
        @Named("offAmazonBudgetControlStrategy")
        public var offAmazonBudgetControlStrategy: Amazon.Ads.Sponsored.Products.UpdateBudgetSettings.OffAmazonBudgetControlStrategy?

        public init(offAmazonBudgetControlStrategy: Amazon.Ads.Sponsored.Products.UpdateBudgetSettings.OffAmazonBudgetControlStrategy? = nil) {
            self.offAmazonBudgetControlStrategy = offAmazonBudgetControlStrategy
        }
    }
}

extension Amazon.Ads.Sponsored.Products.UpdateBudgetSettings.OffAmazonBudgetControlStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MAXIMIZE_REACH": .maximizeReach
            case "MINIMIZE_SPEND": .minimizeSpend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .maximizeReach: "MAXIMIZE_REACH"
        case .minimizeSpend: "MINIMIZE_SPEND"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.UpdateBudgetSettings {
    public enum OffAmazonBudgetControlStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maximizeReach
        case minimizeSpend
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetSettings: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceBudgetAllocation")
        public var marketplaceBudgetAllocation: Amazon.Ads.Sponsored.Products.BudgetSettings.MarketplaceBudgetAllocation?
        @Named("offAmazonBudgetControlStrategy")
        public var offAmazonBudgetControlStrategy: Amazon.Ads.Sponsored.Products.BudgetSettings.OffAmazonBudgetControlStrategy?

        public init(
            marketplaceBudgetAllocation: Amazon.Ads.Sponsored.Products.BudgetSettings.MarketplaceBudgetAllocation? = nil,
            offAmazonBudgetControlStrategy: Amazon.Ads.Sponsored.Products.BudgetSettings.OffAmazonBudgetControlStrategy? = nil
        ) {
            self.marketplaceBudgetAllocation = marketplaceBudgetAllocation
            self.offAmazonBudgetControlStrategy = offAmazonBudgetControlStrategy
        }
    }
}

extension Amazon.Ads.Sponsored.Products.BudgetSettings.MarketplaceBudgetAllocation {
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

extension Amazon.Ads.Sponsored.Products.BudgetSettings.OffAmazonBudgetControlStrategy {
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

extension Amazon.Ads.Sponsored.Products.BudgetSettings {
    public enum MarketplaceBudgetAllocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.BudgetSettings {
    public enum OffAmazonBudgetControlStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maximizeReach
        case minimizeSpend
        case other(String)
    }
}

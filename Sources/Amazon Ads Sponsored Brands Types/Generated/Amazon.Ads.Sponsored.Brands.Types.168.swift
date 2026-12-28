public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalSettings: Hashable, Sendable, JSON.Coded {
        public var goal: Amazon.Ads.Sponsored.Brands.GoalSettings.Goal
        public var kpi: Amazon.Ads.Sponsored.Brands.GoalSettings.Kpi

        public init(goal: Amazon.Ads.Sponsored.Brands.GoalSettings.Goal, kpi: Amazon.Ads.Sponsored.Brands.GoalSettings.Kpi) {
            self.goal = goal
            self.kpi = kpi
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.GoalSettings.Goal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWARENESS": .awareness
            case "CONSIDERATION": .consideration
            case "CONVERSIONS": .conversions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awareness: "AWARENESS"
        case .consideration: "CONSIDERATION"
        case .conversions: "CONVERSIONS"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.GoalSettings.Kpi {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLICKS": .clicks
            case "TOP_OF_SEARCH_IMPRESSION_SHARE": .topOfSearchImpressionShare
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clicks: "CLICKS"
        case .topOfSearchImpressionShare: "TOP_OF_SEARCH_IMPRESSION_SHARE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.GoalSettings {
    public enum Goal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awareness
        case consideration
        case conversions
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Brands.GoalSettings {
    public enum Kpi: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clicks
        case topOfSearchImpressionShare
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateGoalSettings: Hashable, Sendable, JSON.Coded {
        public var kpi: Amazon.Ads.Sponsored.Brands.CreateGoalSettings.Kpi

        public init(kpi: Amazon.Ads.Sponsored.Brands.CreateGoalSettings.Kpi) {
            self.kpi = kpi
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateGoalSettings.Kpi {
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

extension Amazon.Ads.Sponsored.Brands.CreateGoalSettings {
    public enum Kpi: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clicks
        case topOfSearchImpressionShare
        case other(String)
    }
}

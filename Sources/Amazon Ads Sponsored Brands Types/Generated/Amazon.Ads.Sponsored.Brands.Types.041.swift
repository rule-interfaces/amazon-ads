public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignGoalFilter: Hashable, Sendable, JSON.Coded {
        public var include: [Amazon.Ads.Sponsored.Brands.CampaignGoalFilter.Include]

        public init(include: [Amazon.Ads.Sponsored.Brands.CampaignGoalFilter.Include]) {
            self.include = include
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CampaignGoalFilter.Include {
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

extension Amazon.Ads.Sponsored.Brands.CampaignGoalFilter {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awareness
        case consideration
        case conversions
        case other(String)
    }
}

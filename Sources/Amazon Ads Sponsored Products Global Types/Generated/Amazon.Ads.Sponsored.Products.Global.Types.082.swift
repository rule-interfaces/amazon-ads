public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMarketplaceAdGroupFieldOverrides: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var state: Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdGroupFieldOverrides.State?
        public var tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?

        public init(
            name: String? = nil,
            state: Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdGroupFieldOverrides.State? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]? = nil
        ) {
            self.name = name
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdGroupFieldOverrides.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARCHIVED": .archived
            case "ENABLED": .enabled
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .archived: "ARCHIVED"
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceAdGroupFieldOverrides {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

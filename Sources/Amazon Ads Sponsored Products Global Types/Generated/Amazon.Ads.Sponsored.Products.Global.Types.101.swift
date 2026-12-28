import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMarketplaceTargetFieldOverrides: Hashable, Sendable, JSON.Coded {
        public var state: Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceTargetFieldOverrides.State?
        public var tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?
        @Named("targetDetails")
        public var targetDetails: Amazon.Ads.Sponsored.Products.Global.CreateOverridableTargets?

        public init(
            state: Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceTargetFieldOverrides.State? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]? = nil,
            targetDetails: Amazon.Ads.Sponsored.Products.Global.CreateOverridableTargets? = nil
        ) {
            self.state = state
            self.tags = tags
            self.targetDetails = targetDetails
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceTargetFieldOverrides.State {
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

extension Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceTargetFieldOverrides {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

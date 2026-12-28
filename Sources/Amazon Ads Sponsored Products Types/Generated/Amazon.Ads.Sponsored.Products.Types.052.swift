import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetUpdate: Hashable, Sendable, JSON.Coded {
        @Named("targetId")
        public var targetId: String
        public var bid: Amazon.Ads.Sponsored.Products.UpdateTargetBid?
        public var state: Amazon.Ads.Sponsored.Products.TargetUpdate.State?
        public var tags: [Amazon.Ads.Sponsored.Products.CreateTag]?

        public init(
            targetId: String,
            bid: Amazon.Ads.Sponsored.Products.UpdateTargetBid? = nil,
            state: Amazon.Ads.Sponsored.Products.TargetUpdate.State? = nil,
            tags: [Amazon.Ads.Sponsored.Products.CreateTag]? = nil
        ) {
            self.targetId = targetId
            self.bid = bid
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.TargetUpdate.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.TargetUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

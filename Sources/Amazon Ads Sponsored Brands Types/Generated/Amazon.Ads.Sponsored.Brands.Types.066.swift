import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetUpdate: Hashable, Sendable, JSON.Coded {
        @Named("targetId")
        public var targetId: String
        public var bid: Amazon.Ads.Sponsored.Brands.UpdateTargetBid?
        public var state: Amazon.Ads.Sponsored.Brands.TargetUpdate.State?

        public init(targetId: String, bid: Amazon.Ads.Sponsored.Brands.UpdateTargetBid? = nil, state: Amazon.Ads.Sponsored.Brands.TargetUpdate.State? = nil) {
            self.targetId = targetId
            self.bid = bid
            self.state = state
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.TargetUpdate.State {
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

extension Amazon.Ads.Sponsored.Brands.TargetUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

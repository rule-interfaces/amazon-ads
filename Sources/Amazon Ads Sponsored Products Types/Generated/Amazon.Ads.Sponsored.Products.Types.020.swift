import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupUpdate: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("adSettings")
        public var adSettings: Amazon.Ads.Sponsored.Products.UpdateAdSettings?
        public var bid: Amazon.Ads.Sponsored.Products.UpdateAdGroupBid?
        public var name: String?
        public var state: Amazon.Ads.Sponsored.Products.AdGroupUpdate.State?
        public var tags: [Amazon.Ads.Sponsored.Products.CreateTag]?

        public init(
            adGroupId: String,
            adSettings: Amazon.Ads.Sponsored.Products.UpdateAdSettings? = nil,
            bid: Amazon.Ads.Sponsored.Products.UpdateAdGroupBid? = nil,
            name: String? = nil,
            state: Amazon.Ads.Sponsored.Products.AdGroupUpdate.State? = nil,
            tags: [Amazon.Ads.Sponsored.Products.CreateTag]? = nil
        ) {
            self.adGroupId = adGroupId
            self.adSettings = adSettings
            self.bid = bid
            self.name = name
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdGroupUpdate.State {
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

extension Amazon.Ads.Sponsored.Products.AdGroupUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

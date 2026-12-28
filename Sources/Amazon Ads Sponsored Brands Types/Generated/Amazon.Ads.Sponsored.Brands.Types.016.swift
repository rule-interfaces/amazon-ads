import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupUpdate: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        public var name: String?
        public var state: Amazon.Ads.Sponsored.Brands.AdGroupUpdate.State?
        public var tags: [Amazon.Ads.Sponsored.Brands.CreateTag]?

        public init(adGroupId: String, name: String? = nil, state: Amazon.Ads.Sponsored.Brands.AdGroupUpdate.State? = nil, tags: [Amazon.Ads.Sponsored.Brands.CreateTag]? = nil) {
            self.adGroupId = adGroupId
            self.name = name
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdGroupUpdate.State {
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

extension Amazon.Ads.Sponsored.Brands.AdGroupUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

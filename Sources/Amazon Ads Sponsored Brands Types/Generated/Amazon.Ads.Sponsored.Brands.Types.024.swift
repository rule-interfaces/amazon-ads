import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdUpdate: Hashable, Sendable, JSON.Coded {
        @Named("adId")
        public var adId: String
        public var creative: Amazon.Ads.Sponsored.Brands.AdUpdate.Creative?
        public var name: String?
        public var state: Amazon.Ads.Sponsored.Brands.AdUpdate.State?
        public var tags: [Amazon.Ads.Sponsored.Brands.CreateTag]?

        @inline(never)
        public init(
            adId: String,
            creative: Amazon.Ads.Sponsored.Brands.AdUpdate.Creative? = nil,
            name: String? = nil,
            state: Amazon.Ads.Sponsored.Brands.AdUpdate.State? = nil,
            tags: [Amazon.Ads.Sponsored.Brands.CreateTag]? = nil
        ) {
            self.adId = adId
            self.creative = creative
            self.name = name
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdUpdate.State {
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

extension Amazon.Ads.Sponsored.Brands.AdUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creative: Hashable, Sendable, JSON.Coded {
        @Named("componentCreative")
        public var componentCreative: Amazon.Ads.Sponsored.Brands.UpdateComponentCreative

        @inline(never)
        public init(componentCreative: Amazon.Ads.Sponsored.Brands.UpdateComponentCreative) {
            self.componentCreative = componentCreative
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

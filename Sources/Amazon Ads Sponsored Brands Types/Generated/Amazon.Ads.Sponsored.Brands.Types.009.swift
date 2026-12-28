import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupCreate: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Brands.AdGroupCreate.AdProduct
        @Named("campaignId")
        public var campaignId: String
        public var name: String
        public var state: Amazon.Ads.Sponsored.Brands.AdGroupCreate.State
        public var tags: [Amazon.Ads.Sponsored.Brands.CreateTag]?

        public init(campaignId: String, name: String, state: Amazon.Ads.Sponsored.Brands.AdGroupCreate.State, tags: [Amazon.Ads.Sponsored.Brands.CreateTag]? = nil) {
            self.campaignId = campaignId
            self.name = name
            self.state = state
            self.tags = tags
            self.adProduct = .sponsoredBrands
        }

        private init(
            adProduct: Amazon.Ads.Sponsored.Brands.AdGroupCreate.AdProduct,
            campaignId: String,
            name: String,
            state: Amazon.Ads.Sponsored.Brands.AdGroupCreate.State,
            tags: [Amazon.Ads.Sponsored.Brands.CreateTag]?
        ) {
            self.adProduct = adProduct
            self.campaignId = campaignId
            self.name = name
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdGroupCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.AdGroupCreate.State {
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

extension Amazon.Ads.Sponsored.Brands.AdGroupCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredBrands = "SPONSORED_BRANDS"
    }
}

extension Amazon.Ads.Sponsored.Brands.AdGroupCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

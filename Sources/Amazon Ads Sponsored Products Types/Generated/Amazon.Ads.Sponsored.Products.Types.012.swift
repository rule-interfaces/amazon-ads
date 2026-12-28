import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupCreate: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.AdGroupCreate.AdProduct
        public var bid: Amazon.Ads.Sponsored.Products.CreateAdGroupBid
        @Named("campaignId")
        public var campaignId: String
        public var name: String
        public var state: Amazon.Ads.Sponsored.Products.AdGroupCreate.State
        @Named("adSettings")
        public var adSettings: Amazon.Ads.Sponsored.Products.CreateAdSettings?
        public var tags: [Amazon.Ads.Sponsored.Products.CreateTag]?

        public init(
            bid: Amazon.Ads.Sponsored.Products.CreateAdGroupBid,
            campaignId: String,
            name: String,
            state: Amazon.Ads.Sponsored.Products.AdGroupCreate.State,
            adSettings: Amazon.Ads.Sponsored.Products.CreateAdSettings? = nil,
            tags: [Amazon.Ads.Sponsored.Products.CreateTag]? = nil
        ) {
            self.bid = bid
            self.campaignId = campaignId
            self.name = name
            self.state = state
            self.adSettings = adSettings
            self.tags = tags
            self.adProduct = .sponsoredProducts
        }

        private init(
            adProduct: Amazon.Ads.Sponsored.Products.AdGroupCreate.AdProduct,
            bid: Amazon.Ads.Sponsored.Products.CreateAdGroupBid,
            campaignId: String,
            name: String,
            state: Amazon.Ads.Sponsored.Products.AdGroupCreate.State,
            adSettings: Amazon.Ads.Sponsored.Products.CreateAdSettings?,
            tags: [Amazon.Ads.Sponsored.Products.CreateTag]?
        ) {
            self.adProduct = adProduct
            self.bid = bid
            self.campaignId = campaignId
            self.name = name
            self.state = state
            self.adSettings = adSettings
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdGroupCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.AdGroupCreate.State {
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

extension Amazon.Ads.Sponsored.Products.AdGroupCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.AdGroupCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

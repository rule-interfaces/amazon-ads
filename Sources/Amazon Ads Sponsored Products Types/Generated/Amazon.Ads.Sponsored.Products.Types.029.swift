import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdUpdate: Hashable, Sendable, JSON.Coded {
        @Named("adId")
        public var adId: String
        public var creative: Amazon.Ads.Sponsored.Products.AdUpdate.Creative?
        public var state: Amazon.Ads.Sponsored.Products.AdUpdate.State?
        public var tags: [Amazon.Ads.Sponsored.Products.CreateTag]?

        public init(
            adId: String,
            creative: Amazon.Ads.Sponsored.Products.AdUpdate.Creative? = nil,
            state: Amazon.Ads.Sponsored.Products.AdUpdate.State? = nil,
            tags: [Amazon.Ads.Sponsored.Products.CreateTag]? = nil
        ) {
            self.adId = adId
            self.creative = creative
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdUpdate.State {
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

extension Amazon.Ads.Sponsored.Products.AdUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creative: Hashable, Sendable, JSON.Coded {
        @Named("productCreative")
        public var productCreative: Amazon.Ads.Sponsored.Products.UpdateProductCreative

        public init(productCreative: Amazon.Ads.Sponsored.Products.UpdateProductCreative) {
            self.productCreative = productCreative
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

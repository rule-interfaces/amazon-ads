import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdCreate: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.AdCreate.AdProduct
        @Named("adType")
        public let adType: Amazon.Ads.Sponsored.Products.AdCreate.AdType
        public var creative: Amazon.Ads.Sponsored.Products.AdCreate.Creative
        public var state: Amazon.Ads.Sponsored.Products.AdCreate.State
        public var tags: [Amazon.Ads.Sponsored.Products.CreateTag]?

        public init(
            adGroupId: String,
            creative: Amazon.Ads.Sponsored.Products.AdCreate.Creative,
            state: Amazon.Ads.Sponsored.Products.AdCreate.State,
            tags: [Amazon.Ads.Sponsored.Products.CreateTag]? = nil
        ) {
            self.adGroupId = adGroupId
            self.creative = creative
            self.state = state
            self.tags = tags
            self.adProduct = .sponsoredProducts
            self.adType = .productAd
        }

        private init(
            adGroupId: String,
            adProduct: Amazon.Ads.Sponsored.Products.AdCreate.AdProduct,
            adType: Amazon.Ads.Sponsored.Products.AdCreate.AdType,
            creative: Amazon.Ads.Sponsored.Products.AdCreate.Creative,
            state: Amazon.Ads.Sponsored.Products.AdCreate.State,
            tags: [Amazon.Ads.Sponsored.Products.CreateTag]?
        ) {
            self.adGroupId = adGroupId
            self.adProduct = adProduct
            self.adType = adType
            self.creative = creative
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.AdCreate.AdType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.AdCreate.State {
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

extension Amazon.Ads.Sponsored.Products.AdCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.AdCreate {
    public enum AdType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAd = "PRODUCT_AD"
    }
}

extension Amazon.Ads.Sponsored.Products.AdCreate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creative: Hashable, Sendable, JSON.Coded {
        @Named("productCreative")
        public var productCreative: Amazon.Ads.Sponsored.Products.CreateProductCreative

        public init(productCreative: Amazon.Ads.Sponsored.Products.CreateProductCreative) {
            self.productCreative = productCreative
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

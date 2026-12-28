import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductTarget: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public let matchType: Amazon.Ads.Sponsored.Brands.CreateProductTarget.MatchType
        public var product: Amazon.Ads.Sponsored.Brands.CreateProductValue
        @Named("productIdType")
        public let productIdType: Amazon.Ads.Sponsored.Brands.CreateProductTarget.ProductIdType

        public init(product: Amazon.Ads.Sponsored.Brands.CreateProductValue) {
            self.product = product
            self.matchType = .productExact
            self.productIdType = .asin
        }

        private init(
            matchType: Amazon.Ads.Sponsored.Brands.CreateProductTarget.MatchType,
            product: Amazon.Ads.Sponsored.Brands.CreateProductValue,
            productIdType: Amazon.Ads.Sponsored.Brands.CreateProductTarget.ProductIdType
        ) {
            self.matchType = matchType
            self.product = product
            self.productIdType = productIdType
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateProductTarget.MatchType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.CreateProductTarget.ProductIdType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.CreateProductTarget {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productExact = "PRODUCT_EXACT"
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateProductTarget {
    public enum ProductIdType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case asin = "ASIN"
    }
}

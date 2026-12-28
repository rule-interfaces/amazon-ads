import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductTarget: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public let matchType: Amazon.Ads.Sponsored.Brands.ProductTarget.MatchType
        public var product: Amazon.Ads.Sponsored.Brands.ProductValue
        @Named("productIdType")
        public let productIdType: Amazon.Ads.Sponsored.Brands.ProductTarget.ProductIdType

        public init(product: Amazon.Ads.Sponsored.Brands.ProductValue) {
            self.product = product
            self.matchType = .productExact
            self.productIdType = .asin
        }

        private init(
            matchType: Amazon.Ads.Sponsored.Brands.ProductTarget.MatchType,
            product: Amazon.Ads.Sponsored.Brands.ProductValue,
            productIdType: Amazon.Ads.Sponsored.Brands.ProductTarget.ProductIdType
        ) {
            self.matchType = matchType
            self.product = product
            self.productIdType = productIdType
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.ProductTarget.MatchType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.ProductTarget.ProductIdType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.ProductTarget {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productExact = "PRODUCT_EXACT"
    }
}

extension Amazon.Ads.Sponsored.Brands.ProductTarget {
    public enum ProductIdType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case asin = "ASIN"
    }
}

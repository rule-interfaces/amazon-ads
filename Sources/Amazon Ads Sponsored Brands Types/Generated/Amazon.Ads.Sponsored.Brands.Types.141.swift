import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAdvertisedProducts: Hashable, Sendable, JSON.Coded {
        @Named("productIdType")
        public let productIdType: Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts.ProductIdType
        @Named("productId")
        public var productId: String?

        public init(productId: String? = nil) {
            self.productId = productId
            self.productIdType = .asin
        }

        private init(productIdType: Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts.ProductIdType, productId: String?) {
            self.productIdType = productIdType
            self.productId = productId
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts.ProductIdType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts {
    public enum ProductIdType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case asin = "ASIN"
    }
}

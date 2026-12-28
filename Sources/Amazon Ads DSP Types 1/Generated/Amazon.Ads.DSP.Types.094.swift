import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAdvertisedProducts: Hashable, Sendable, JSON.Coded {
        @Named("productId")
        public var productId: String
        @Named("productIdType")
        public let productIdType: Amazon.Ads.DSP.CreateAdvertisedProducts.ProductIdType

        public init(productId: String) {
            self.productId = productId
            self.productIdType = .asin
        }

        private init(productId: String, productIdType: Amazon.Ads.DSP.CreateAdvertisedProducts.ProductIdType) {
            self.productId = productId
            self.productIdType = productIdType
        }
    }
}

extension Amazon.Ads.DSP.CreateAdvertisedProducts.ProductIdType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.CreateAdvertisedProducts {
    public enum ProductIdType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case asin = "ASIN"
    }
}

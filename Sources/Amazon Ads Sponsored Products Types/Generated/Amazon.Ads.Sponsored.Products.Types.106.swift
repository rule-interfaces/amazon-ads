import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAdvertisedProducts: Hashable, Sendable, JSON.Coded {
        @Named("productId")
        public var productId: String
        @Named("productIdType")
        public var productIdType: Amazon.Ads.Sponsored.Products.CreateAdvertisedProducts.ProductIdType
        @Named("globalStoreSetting")
        public var globalStoreSetting: Amazon.Ads.Sponsored.Products.CreateGlobalStoreSettings?

        public init(
            productId: String,
            productIdType: Amazon.Ads.Sponsored.Products.CreateAdvertisedProducts.ProductIdType,
            globalStoreSetting: Amazon.Ads.Sponsored.Products.CreateGlobalStoreSettings? = nil
        ) {
            self.productId = productId
            self.productIdType = productIdType
            self.globalStoreSetting = globalStoreSetting
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateAdvertisedProducts.ProductIdType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASIN": .asin
            case "SKU": .sku
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asin: "ASIN"
        case .sku: "SKU"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateAdvertisedProducts {
    public enum ProductIdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asin
        case sku
        case other(String)
    }
}

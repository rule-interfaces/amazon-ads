import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAdvertisedProducts: Hashable, Sendable, JSON.Coded {
        @Named("productIdType")
        public var productIdType: Amazon.Ads.Sponsored.Products.Global.CreateAdvertisedProducts.ProductIdType
        @Named("marketplaceSettings")
        public var marketplaceSettings: [Amazon.Ads.Sponsored.Products.Global.CreateAdvertisedProductMarketplaceSetting]?

        public init(
            productIdType: Amazon.Ads.Sponsored.Products.Global.CreateAdvertisedProducts.ProductIdType,
            marketplaceSettings: [Amazon.Ads.Sponsored.Products.Global.CreateAdvertisedProductMarketplaceSetting]? = nil
        ) {
            self.productIdType = productIdType
            self.marketplaceSettings = marketplaceSettings
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateAdvertisedProducts.ProductIdType {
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

extension Amazon.Ads.Sponsored.Products.Global.CreateAdvertisedProducts {
    public enum ProductIdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asin
        case sku
        case other(String)
    }
}

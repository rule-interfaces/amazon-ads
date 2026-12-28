import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertisedProducts: Hashable, Sendable, JSON.Coded {
        @Named("productIdType")
        public var productIdType: Amazon.Ads.Sponsored.Products.Global.AdvertisedProducts.ProductIdType
        @Named("marketplaceSettings")
        public var marketplaceSettings: [Amazon.Ads.Sponsored.Products.Global.AdvertisedProductMarketplaceSetting]?
        @Named("resolvedProductIdType")
        public var resolvedProductIdType: Amazon.Ads.Sponsored.Products.Global.AdvertisedProducts.ResolvedProductIdType?

        public init(
            productIdType: Amazon.Ads.Sponsored.Products.Global.AdvertisedProducts.ProductIdType,
            marketplaceSettings: [Amazon.Ads.Sponsored.Products.Global.AdvertisedProductMarketplaceSetting]? = nil,
            resolvedProductIdType: Amazon.Ads.Sponsored.Products.Global.AdvertisedProducts.ResolvedProductIdType? = nil
        ) {
            self.productIdType = productIdType
            self.marketplaceSettings = marketplaceSettings
            self.resolvedProductIdType = resolvedProductIdType
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdvertisedProducts.ProductIdType {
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

extension Amazon.Ads.Sponsored.Products.Global.AdvertisedProducts.ResolvedProductIdType {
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

extension Amazon.Ads.Sponsored.Products.Global.AdvertisedProducts {
    public enum ProductIdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asin
        case sku
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdvertisedProducts {
    public enum ResolvedProductIdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asin
        case sku
        case other(String)
    }
}

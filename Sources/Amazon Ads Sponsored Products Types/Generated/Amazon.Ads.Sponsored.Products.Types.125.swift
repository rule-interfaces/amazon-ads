import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertisedProducts: Hashable, Sendable, JSON.Coded {
        @Named("productId")
        public var productId: String
        @Named("productIdType")
        public var productIdType: Amazon.Ads.Sponsored.Products.AdvertisedProducts.ProductIdType
        @Named("globalStoreSetting")
        public var globalStoreSetting: Amazon.Ads.Sponsored.Products.GlobalStoreSettings?
        @Named("resolvedProductId")
        public var resolvedProductId: String?
        @Named("resolvedProductIdType")
        public var resolvedProductIdType: Amazon.Ads.Sponsored.Products.AdvertisedProducts.ResolvedProductIdType?

        public init(
            productId: String,
            productIdType: Amazon.Ads.Sponsored.Products.AdvertisedProducts.ProductIdType,
            globalStoreSetting: Amazon.Ads.Sponsored.Products.GlobalStoreSettings? = nil,
            resolvedProductId: String? = nil,
            resolvedProductIdType: Amazon.Ads.Sponsored.Products.AdvertisedProducts.ResolvedProductIdType? = nil
        ) {
            self.productId = productId
            self.productIdType = productIdType
            self.globalStoreSetting = globalStoreSetting
            self.resolvedProductId = resolvedProductId
            self.resolvedProductIdType = resolvedProductIdType
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdvertisedProducts.ProductIdType {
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

extension Amazon.Ads.Sponsored.Products.AdvertisedProducts.ResolvedProductIdType {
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

extension Amazon.Ads.Sponsored.Products.AdvertisedProducts {
    public enum ProductIdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asin
        case sku
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.AdvertisedProducts {
    public enum ResolvedProductIdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asin
        case sku
        case other(String)
    }
}

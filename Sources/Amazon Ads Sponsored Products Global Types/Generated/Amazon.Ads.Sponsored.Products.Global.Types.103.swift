import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductTarget: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public var matchType: Amazon.Ads.Sponsored.Products.Global.CreateProductTarget.MatchType
        public var product: Amazon.Ads.Sponsored.Products.Global.CreateProductValue
        @Named("productIdType")
        public var productIdType: Amazon.Ads.Sponsored.Products.Global.CreateProductTarget.ProductIdType

        public init(
            matchType: Amazon.Ads.Sponsored.Products.Global.CreateProductTarget.MatchType,
            product: Amazon.Ads.Sponsored.Products.Global.CreateProductValue,
            productIdType: Amazon.Ads.Sponsored.Products.Global.CreateProductTarget.ProductIdType
        ) {
            self.matchType = matchType
            self.product = product
            self.productIdType = productIdType
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateProductTarget.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRODUCT_EXACT": .productExact
            case "PRODUCT_SIMILAR": .productSimilar
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .productExact: "PRODUCT_EXACT"
        case .productSimilar: "PRODUCT_SIMILAR"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateProductTarget.ProductIdType {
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

extension Amazon.Ads.Sponsored.Products.Global.CreateProductTarget {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case productExact
        case productSimilar
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateProductTarget {
    public enum ProductIdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asin
        case sku
        case other(String)
    }
}

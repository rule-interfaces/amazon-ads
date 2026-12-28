import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductTarget: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public var matchType: Amazon.Ads.DSP.CreateProductTarget.MatchType
        public var product: Amazon.Ads.DSP.CreateProductValue
        @Named("productIdType")
        public let productIdType: Amazon.Ads.DSP.CreateProductTarget.ProductIdType

        public init(matchType: Amazon.Ads.DSP.CreateProductTarget.MatchType, product: Amazon.Ads.DSP.CreateProductValue) {
            self.matchType = matchType
            self.product = product
            self.productIdType = .asin
        }

        private init(matchType: Amazon.Ads.DSP.CreateProductTarget.MatchType, product: Amazon.Ads.DSP.CreateProductValue, productIdType: Amazon.Ads.DSP.CreateProductTarget.ProductIdType) {
            self.matchType = matchType
            self.product = product
            self.productIdType = productIdType
        }
    }
}

extension Amazon.Ads.DSP.CreateProductTarget.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRODUCT_COMPLEMENTS": .productComplements
            case "PRODUCT_EXACT": .productExact
            case "PRODUCT_REMARKETING": .productRemarketing
            case "PRODUCT_SIMILAR": .productSimilar
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .productComplements: "PRODUCT_COMPLEMENTS"
        case .productExact: "PRODUCT_EXACT"
        case .productRemarketing: "PRODUCT_REMARKETING"
        case .productSimilar: "PRODUCT_SIMILAR"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateProductTarget.ProductIdType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.CreateProductTarget {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case productComplements
        case productExact
        case productRemarketing
        case productSimilar
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateProductTarget {
    public enum ProductIdType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case asin = "ASIN"
    }
}

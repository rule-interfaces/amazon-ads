public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductTarget: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public var matchType: Amazon.Ads.DSP.ProductTarget.MatchType
        public var product: Amazon.Ads.DSP.ProductValue
        @Named("productIdType")
        public let productIdType: Amazon.Ads.DSP.ProductTarget.ProductIdType

        public init(matchType: Amazon.Ads.DSP.ProductTarget.MatchType, product: Amazon.Ads.DSP.ProductValue) {
            self.matchType = matchType
            self.product = product
            self.productIdType = .asin
        }

        private init(matchType: Amazon.Ads.DSP.ProductTarget.MatchType, product: Amazon.Ads.DSP.ProductValue, productIdType: Amazon.Ads.DSP.ProductTarget.ProductIdType) {
            self.matchType = matchType
            self.product = product
            self.productIdType = productIdType
        }
    }
}

extension Amazon.Ads.DSP.ProductTarget.MatchType {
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

extension Amazon.Ads.DSP.ProductTarget.ProductIdType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.ProductTarget {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case productComplements
        case productExact
        case productRemarketing
        case productSimilar
        case other(String)
    }
}

extension Amazon.Ads.DSP.ProductTarget {
    public enum ProductIdType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case asin = "ASIN"
    }
}

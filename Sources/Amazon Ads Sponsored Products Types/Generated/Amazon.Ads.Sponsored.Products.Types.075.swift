import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    public enum CreateTargetDetails: Hashable, Sendable, JSON.Coded {
        indirect case keywordTarget(Amazon.Ads.Sponsored.Products.CreateTargetDetails.KeywordTarget)
        indirect case productTarget(Amazon.Ads.Sponsored.Products.CreateTargetDetails.ProductTarget)
        indirect case productCategoryTarget(Amazon.Ads.Sponsored.Products.CreateTargetDetails.ProductCategoryTarget)
        indirect case locationTarget(Amazon.Ads.Sponsored.Products.CreateTargetDetails.LocationTarget)
        indirect case themeTarget(Amazon.Ads.Sponsored.Products.CreateTargetDetails.ThemeTarget)
        case other(JSON)
    }
}

extension Amazon.Ads.Sponsored.Products.CreateTargetDetails {
    public static var coder: Amazon.Ads.Sponsored.Products.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.Sponsored.Products.has(json, ["keywordTarget"]) {
                    return .keywordTarget(try Amazon.Ads.Sponsored.Products.CreateTargetDetails.KeywordTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.has(json, ["productTarget"]) {
                    return .productTarget(try Amazon.Ads.Sponsored.Products.CreateTargetDetails.ProductTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.has(json, ["productCategoryTarget"]) {
                    return .productCategoryTarget(try Amazon.Ads.Sponsored.Products.CreateTargetDetails.ProductCategoryTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.has(json, ["locationTarget"]) {
                    return .locationTarget(try Amazon.Ads.Sponsored.Products.CreateTargetDetails.LocationTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.has(json, ["themeTarget"]) {
                    return .themeTarget(try Amazon.Ads.Sponsored.Products.CreateTargetDetails.ThemeTarget.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .keywordTarget(let value): try Amazon.Ads.Sponsored.Products.CreateTargetDetails.KeywordTarget.coder.json(value)
                case .productTarget(let value): try Amazon.Ads.Sponsored.Products.CreateTargetDetails.ProductTarget.coder.json(value)
                case .productCategoryTarget(let value): try Amazon.Ads.Sponsored.Products.CreateTargetDetails.ProductCategoryTarget.coder.json(value)
                case .locationTarget(let value): try Amazon.Ads.Sponsored.Products.CreateTargetDetails.LocationTarget.coder.json(value)
                case .themeTarget(let value): try Amazon.Ads.Sponsored.Products.CreateTargetDetails.ThemeTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.Sponsored.Products.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordTarget: Hashable, Sendable, JSON.Coded {
        @Named("keywordTarget")
        public var keywordTarget: Amazon.Ads.Sponsored.Products.CreateKeywordTarget

        public init(keywordTarget: Amazon.Ads.Sponsored.Products.CreateKeywordTarget) {
            self.keywordTarget = keywordTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductTarget: Hashable, Sendable, JSON.Coded {
        @Named("productTarget")
        public var productTarget: Amazon.Ads.Sponsored.Products.CreateProductTarget

        public init(productTarget: Amazon.Ads.Sponsored.Products.CreateProductTarget) {
            self.productTarget = productTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryTarget")
        public var productCategoryTarget: Amazon.Ads.Sponsored.Products.CreateProductCategoryTarget

        public init(productCategoryTarget: Amazon.Ads.Sponsored.Products.CreateProductCategoryTarget) {
            self.productCategoryTarget = productCategoryTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationTarget: Hashable, Sendable, JSON.Coded {
        @Named("locationTarget")
        public var locationTarget: Amazon.Ads.Sponsored.Products.CreateLocationTarget

        public init(locationTarget: Amazon.Ads.Sponsored.Products.CreateLocationTarget) {
            self.locationTarget = locationTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("themeTarget")
        public var themeTarget: Amazon.Ads.Sponsored.Products.CreateThemeTarget

        public init(themeTarget: Amazon.Ads.Sponsored.Products.CreateThemeTarget) {
            self.themeTarget = themeTarget
        }
    }
}

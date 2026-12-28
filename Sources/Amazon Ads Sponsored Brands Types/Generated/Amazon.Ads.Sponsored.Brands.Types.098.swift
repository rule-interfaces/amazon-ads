import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    public enum CreateTargetDetails: Hashable, Sendable, JSON.Coded {
        indirect case keywordTarget(Amazon.Ads.Sponsored.Brands.CreateTargetDetails.KeywordTarget)
        indirect case productTarget(Amazon.Ads.Sponsored.Brands.CreateTargetDetails.ProductTarget)
        indirect case productCategoryTarget(Amazon.Ads.Sponsored.Brands.CreateTargetDetails.ProductCategoryTarget)
        indirect case themeTarget(Amazon.Ads.Sponsored.Brands.CreateTargetDetails.ThemeTarget)
        case other(JSON)
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateTargetDetails {
    public static var coder: Amazon.Ads.Sponsored.Brands.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.Sponsored.Brands.has(json, ["keywordTarget"]) {
                    return .keywordTarget(try Amazon.Ads.Sponsored.Brands.CreateTargetDetails.KeywordTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Brands.has(json, ["productTarget"]) {
                    return .productTarget(try Amazon.Ads.Sponsored.Brands.CreateTargetDetails.ProductTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Brands.has(json, ["productCategoryTarget"]) {
                    return .productCategoryTarget(try Amazon.Ads.Sponsored.Brands.CreateTargetDetails.ProductCategoryTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Brands.has(json, ["themeTarget"]) {
                    return .themeTarget(try Amazon.Ads.Sponsored.Brands.CreateTargetDetails.ThemeTarget.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .keywordTarget(let value): try Amazon.Ads.Sponsored.Brands.CreateTargetDetails.KeywordTarget.coder.json(value)
                case .productTarget(let value): try Amazon.Ads.Sponsored.Brands.CreateTargetDetails.ProductTarget.coder.json(value)
                case .productCategoryTarget(let value): try Amazon.Ads.Sponsored.Brands.CreateTargetDetails.ProductCategoryTarget.coder.json(value)
                case .themeTarget(let value): try Amazon.Ads.Sponsored.Brands.CreateTargetDetails.ThemeTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordTarget: Hashable, Sendable, JSON.Coded {
        @Named("keywordTarget")
        public var keywordTarget: Amazon.Ads.Sponsored.Brands.CreateKeywordTarget

        public init(keywordTarget: Amazon.Ads.Sponsored.Brands.CreateKeywordTarget) {
            self.keywordTarget = keywordTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductTarget: Hashable, Sendable, JSON.Coded {
        @Named("productTarget")
        public var productTarget: Amazon.Ads.Sponsored.Brands.CreateProductTarget

        public init(productTarget: Amazon.Ads.Sponsored.Brands.CreateProductTarget) {
            self.productTarget = productTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryTarget")
        public var productCategoryTarget: Amazon.Ads.Sponsored.Brands.CreateProductCategoryTarget

        public init(productCategoryTarget: Amazon.Ads.Sponsored.Brands.CreateProductCategoryTarget) {
            self.productCategoryTarget = productCategoryTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("themeTarget")
        public var themeTarget: Amazon.Ads.Sponsored.Brands.CreateThemeTarget

        public init(themeTarget: Amazon.Ads.Sponsored.Brands.CreateThemeTarget) {
            self.themeTarget = themeTarget
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    public enum CreateTargetDetails: Hashable, Sendable, JSON.Coded {
        indirect case keywordTarget(Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails.KeywordTarget)
        indirect case productTarget(Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails.ProductTarget)
        indirect case productCategoryTarget(Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails.ProductCategoryTarget)
        indirect case themeTarget(Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails.ThemeTarget)
        case other(JSON)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails {
    public static var coder: Amazon.Ads.Sponsored.Products.Global.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.Sponsored.Products.Global.has(json, ["keywordTarget"]) {
                    return .keywordTarget(try Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails.KeywordTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.Global.has(json, ["productTarget"]) {
                    return .productTarget(try Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails.ProductTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.Global.has(json, ["productCategoryTarget"]) {
                    return .productCategoryTarget(try Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails.ProductCategoryTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.Global.has(json, ["themeTarget"]) {
                    return .themeTarget(try Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails.ThemeTarget.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .keywordTarget(let value): try Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails.KeywordTarget.coder.json(value)
                case .productTarget(let value): try Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails.ProductTarget.coder.json(value)
                case .productCategoryTarget(let value): try Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails.ProductCategoryTarget.coder.json(value)
                case .themeTarget(let value): try Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails.ThemeTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordTarget: Hashable, Sendable, JSON.Coded {
        @Named("keywordTarget")
        public var keywordTarget: Amazon.Ads.Sponsored.Products.Global.CreateKeywordTarget

        public init(keywordTarget: Amazon.Ads.Sponsored.Products.Global.CreateKeywordTarget) {
            self.keywordTarget = keywordTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductTarget: Hashable, Sendable, JSON.Coded {
        @Named("productTarget")
        public var productTarget: Amazon.Ads.Sponsored.Products.Global.CreateProductTarget

        public init(productTarget: Amazon.Ads.Sponsored.Products.Global.CreateProductTarget) {
            self.productTarget = productTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryTarget")
        public var productCategoryTarget: Amazon.Ads.Sponsored.Products.Global.CreateProductCategoryTarget

        public init(productCategoryTarget: Amazon.Ads.Sponsored.Products.Global.CreateProductCategoryTarget) {
            self.productCategoryTarget = productCategoryTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("themeTarget")
        public var themeTarget: Amazon.Ads.Sponsored.Products.Global.CreateThemeTarget

        public init(themeTarget: Amazon.Ads.Sponsored.Products.Global.CreateThemeTarget) {
            self.themeTarget = themeTarget
        }
    }
}

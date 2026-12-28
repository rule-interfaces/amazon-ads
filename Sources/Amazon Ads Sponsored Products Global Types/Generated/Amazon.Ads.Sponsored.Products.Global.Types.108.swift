import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    public enum TargetDetails: Hashable, Sendable, JSON.Coded {
        indirect case keywordTarget(Amazon.Ads.Sponsored.Products.Global.TargetDetails.KeywordTarget)
        indirect case productCategoryTarget(Amazon.Ads.Sponsored.Products.Global.TargetDetails.ProductCategoryTarget)
        indirect case productTarget(Amazon.Ads.Sponsored.Products.Global.TargetDetails.ProductTarget)
        indirect case themeTarget(Amazon.Ads.Sponsored.Products.Global.TargetDetails.ThemeTarget)
        case other(JSON)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetDetails {
    public static var coder: Amazon.Ads.Sponsored.Products.Global.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.Sponsored.Products.Global.has(json, ["keywordTarget"]) {
                    return .keywordTarget(try Amazon.Ads.Sponsored.Products.Global.TargetDetails.KeywordTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.Global.has(json, ["productCategoryTarget"]) {
                    return .productCategoryTarget(try Amazon.Ads.Sponsored.Products.Global.TargetDetails.ProductCategoryTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.Global.has(json, ["productTarget"]) {
                    return .productTarget(try Amazon.Ads.Sponsored.Products.Global.TargetDetails.ProductTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.Global.has(json, ["themeTarget"]) {
                    return .themeTarget(try Amazon.Ads.Sponsored.Products.Global.TargetDetails.ThemeTarget.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .keywordTarget(let value): try Amazon.Ads.Sponsored.Products.Global.TargetDetails.KeywordTarget.coder.json(value)
                case .productCategoryTarget(let value): try Amazon.Ads.Sponsored.Products.Global.TargetDetails.ProductCategoryTarget.coder.json(value)
                case .productTarget(let value): try Amazon.Ads.Sponsored.Products.Global.TargetDetails.ProductTarget.coder.json(value)
                case .themeTarget(let value): try Amazon.Ads.Sponsored.Products.Global.TargetDetails.ThemeTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordTarget: Hashable, Sendable, JSON.Coded {
        @Named("keywordTarget")
        public var keywordTarget: Amazon.Ads.Sponsored.Products.Global.KeywordTarget

        public init(keywordTarget: Amazon.Ads.Sponsored.Products.Global.KeywordTarget) {
            self.keywordTarget = keywordTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryTarget")
        public var productCategoryTarget: Amazon.Ads.Sponsored.Products.Global.ProductCategoryTarget

        public init(productCategoryTarget: Amazon.Ads.Sponsored.Products.Global.ProductCategoryTarget) {
            self.productCategoryTarget = productCategoryTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductTarget: Hashable, Sendable, JSON.Coded {
        @Named("productTarget")
        public var productTarget: Amazon.Ads.Sponsored.Products.Global.ProductTarget

        public init(productTarget: Amazon.Ads.Sponsored.Products.Global.ProductTarget) {
            self.productTarget = productTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("themeTarget")
        public var themeTarget: Amazon.Ads.Sponsored.Products.Global.ThemeTarget

        public init(themeTarget: Amazon.Ads.Sponsored.Products.Global.ThemeTarget) {
            self.themeTarget = themeTarget
        }
    }
}

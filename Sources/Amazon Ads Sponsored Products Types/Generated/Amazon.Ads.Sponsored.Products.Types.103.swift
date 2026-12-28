import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    public enum TargetDetails: Hashable, Sendable, JSON.Coded {
        indirect case keywordTarget(Amazon.Ads.Sponsored.Products.TargetDetails.KeywordTarget)
        indirect case locationTarget(Amazon.Ads.Sponsored.Products.TargetDetails.LocationTarget)
        indirect case productCategoryTarget(Amazon.Ads.Sponsored.Products.TargetDetails.ProductCategoryTarget)
        indirect case productTarget(Amazon.Ads.Sponsored.Products.TargetDetails.ProductTarget)
        indirect case themeTarget(Amazon.Ads.Sponsored.Products.TargetDetails.ThemeTarget)
        case other(JSON)
    }
}

extension Amazon.Ads.Sponsored.Products.TargetDetails {
    public static var coder: Amazon.Ads.Sponsored.Products.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.Sponsored.Products.has(json, ["keywordTarget"]) {
                    return .keywordTarget(try Amazon.Ads.Sponsored.Products.TargetDetails.KeywordTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.has(json, ["locationTarget"]) {
                    return .locationTarget(try Amazon.Ads.Sponsored.Products.TargetDetails.LocationTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.has(json, ["productCategoryTarget"]) {
                    return .productCategoryTarget(try Amazon.Ads.Sponsored.Products.TargetDetails.ProductCategoryTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.has(json, ["productTarget"]) {
                    return .productTarget(try Amazon.Ads.Sponsored.Products.TargetDetails.ProductTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.has(json, ["themeTarget"]) {
                    return .themeTarget(try Amazon.Ads.Sponsored.Products.TargetDetails.ThemeTarget.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .keywordTarget(let value): try Amazon.Ads.Sponsored.Products.TargetDetails.KeywordTarget.coder.json(value)
                case .locationTarget(let value): try Amazon.Ads.Sponsored.Products.TargetDetails.LocationTarget.coder.json(value)
                case .productCategoryTarget(let value): try Amazon.Ads.Sponsored.Products.TargetDetails.ProductCategoryTarget.coder.json(value)
                case .productTarget(let value): try Amazon.Ads.Sponsored.Products.TargetDetails.ProductTarget.coder.json(value)
                case .themeTarget(let value): try Amazon.Ads.Sponsored.Products.TargetDetails.ThemeTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.Sponsored.Products.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordTarget: Hashable, Sendable, JSON.Coded {
        @Named("keywordTarget")
        public var keywordTarget: Amazon.Ads.Sponsored.Products.KeywordTarget

        public init(keywordTarget: Amazon.Ads.Sponsored.Products.KeywordTarget) {
            self.keywordTarget = keywordTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationTarget: Hashable, Sendable, JSON.Coded {
        @Named("locationTarget")
        public var locationTarget: Amazon.Ads.Sponsored.Products.LocationTarget

        public init(locationTarget: Amazon.Ads.Sponsored.Products.LocationTarget) {
            self.locationTarget = locationTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryTarget")
        public var productCategoryTarget: Amazon.Ads.Sponsored.Products.ProductCategoryTarget

        public init(productCategoryTarget: Amazon.Ads.Sponsored.Products.ProductCategoryTarget) {
            self.productCategoryTarget = productCategoryTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductTarget: Hashable, Sendable, JSON.Coded {
        @Named("productTarget")
        public var productTarget: Amazon.Ads.Sponsored.Products.ProductTarget

        public init(productTarget: Amazon.Ads.Sponsored.Products.ProductTarget) {
            self.productTarget = productTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("themeTarget")
        public var themeTarget: Amazon.Ads.Sponsored.Products.ThemeTarget

        public init(themeTarget: Amazon.Ads.Sponsored.Products.ThemeTarget) {
            self.themeTarget = themeTarget
        }
    }
}

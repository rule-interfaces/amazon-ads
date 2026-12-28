import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    public enum CreateOverridableTargets: Hashable, Sendable, JSON.Coded {
        indirect case keywordTarget(Amazon.Ads.Sponsored.Products.Global.CreateOverridableTargets.KeywordTarget)
        indirect case themeTarget(Amazon.Ads.Sponsored.Products.Global.CreateOverridableTargets.ThemeTarget)
        case other(JSON)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateOverridableTargets {
    public static var coder: Amazon.Ads.Sponsored.Products.Global.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.Sponsored.Products.Global.has(json, ["keywordTarget"]) {
                    return .keywordTarget(try Amazon.Ads.Sponsored.Products.Global.CreateOverridableTargets.KeywordTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.Global.has(json, ["themeTarget"]) {
                    return .themeTarget(try Amazon.Ads.Sponsored.Products.Global.CreateOverridableTargets.ThemeTarget.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .keywordTarget(let value): try Amazon.Ads.Sponsored.Products.Global.CreateOverridableTargets.KeywordTarget.coder.json(value)
                case .themeTarget(let value): try Amazon.Ads.Sponsored.Products.Global.CreateOverridableTargets.ThemeTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateOverridableTargets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordTarget: Hashable, Sendable, JSON.Coded {
        @Named("keywordTarget")
        public var keywordTarget: Amazon.Ads.Sponsored.Products.Global.CreateKeywordTarget

        public init(keywordTarget: Amazon.Ads.Sponsored.Products.Global.CreateKeywordTarget) {
            self.keywordTarget = keywordTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateOverridableTargets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("themeTarget")
        public var themeTarget: Amazon.Ads.Sponsored.Products.Global.CreateThemeTarget

        public init(themeTarget: Amazon.Ads.Sponsored.Products.Global.CreateThemeTarget) {
            self.themeTarget = themeTarget
        }
    }
}

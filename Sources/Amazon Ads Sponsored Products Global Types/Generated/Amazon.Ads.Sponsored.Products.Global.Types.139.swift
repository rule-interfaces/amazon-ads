import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    public enum OverridableTargets: Hashable, Sendable, JSON.Coded {
        indirect case keywordTarget(Amazon.Ads.Sponsored.Products.Global.OverridableTargets.KeywordTarget)
        indirect case themeTarget(Amazon.Ads.Sponsored.Products.Global.OverridableTargets.ThemeTarget)
        case other(JSON)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.OverridableTargets {
    public static var coder: Amazon.Ads.Sponsored.Products.Global.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.Sponsored.Products.Global.has(json, ["keywordTarget"]) {
                    return .keywordTarget(try Amazon.Ads.Sponsored.Products.Global.OverridableTargets.KeywordTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.Sponsored.Products.Global.has(json, ["themeTarget"]) {
                    return .themeTarget(try Amazon.Ads.Sponsored.Products.Global.OverridableTargets.ThemeTarget.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .keywordTarget(let value): try Amazon.Ads.Sponsored.Products.Global.OverridableTargets.KeywordTarget.coder.json(value)
                case .themeTarget(let value): try Amazon.Ads.Sponsored.Products.Global.OverridableTargets.ThemeTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.Sponsored.Products.Global.OverridableTargets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordTarget: Hashable, Sendable, JSON.Coded {
        @Named("keywordTarget")
        public var keywordTarget: Amazon.Ads.Sponsored.Products.Global.KeywordTarget

        public init(keywordTarget: Amazon.Ads.Sponsored.Products.Global.KeywordTarget) {
            self.keywordTarget = keywordTarget
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.OverridableTargets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("themeTarget")
        public var themeTarget: Amazon.Ads.Sponsored.Products.Global.ThemeTarget

        public init(themeTarget: Amazon.Ads.Sponsored.Products.Global.ThemeTarget) {
            self.themeTarget = themeTarget
        }
    }
}

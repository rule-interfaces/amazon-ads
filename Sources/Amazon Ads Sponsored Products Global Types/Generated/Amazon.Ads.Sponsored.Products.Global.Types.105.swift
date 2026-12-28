import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public var matchType: Amazon.Ads.Sponsored.Products.Global.CreateThemeTarget.MatchType

        public init(matchType: Amazon.Ads.Sponsored.Products.Global.CreateThemeTarget.MatchType) {
            self.matchType = matchType
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateThemeTarget.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEYWORDS_CLOSE_MATCH": .keywordsCloseMatch
            case "KEYWORDS_LOOSE_MATCH": .keywordsLooseMatch
            case "PRODUCT_COMPLEMENTS": .productComplements
            case "PRODUCT_SUBSTITUTES": .productSubstitutes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keywordsCloseMatch: "KEYWORDS_CLOSE_MATCH"
        case .keywordsLooseMatch: "KEYWORDS_LOOSE_MATCH"
        case .productComplements: "PRODUCT_COMPLEMENTS"
        case .productSubstitutes: "PRODUCT_SUBSTITUTES"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateThemeTarget {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keywordsCloseMatch
        case keywordsLooseMatch
        case productComplements
        case productSubstitutes
        case other(String)
    }
}

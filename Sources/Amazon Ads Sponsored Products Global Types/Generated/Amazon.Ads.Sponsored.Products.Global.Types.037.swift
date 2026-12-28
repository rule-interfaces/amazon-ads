public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetMatchTypeFilter: Hashable, Sendable, JSON.Coded {
        public var include: [Amazon.Ads.Sponsored.Products.Global.TargetMatchTypeFilter.Include]

        public init(include: [Amazon.Ads.Sponsored.Products.Global.TargetMatchTypeFilter.Include]) {
            self.include = include
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetMatchTypeFilter.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BROAD": .broad
            case "EXACT": .exact
            case "KEYWORDS_CLOSE_MATCH": .keywordsCloseMatch
            case "KEYWORDS_LOOSE_MATCH": .keywordsLooseMatch
            case "PHRASE": .phrase
            case "PRODUCT_COMPLEMENTS": .productComplements
            case "PRODUCT_EXACT": .productExact
            case "PRODUCT_SIMILAR": .productSimilar
            case "PRODUCT_SUBSTITUTES": .productSubstitutes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .broad: "BROAD"
        case .exact: "EXACT"
        case .keywordsCloseMatch: "KEYWORDS_CLOSE_MATCH"
        case .keywordsLooseMatch: "KEYWORDS_LOOSE_MATCH"
        case .phrase: "PHRASE"
        case .productComplements: "PRODUCT_COMPLEMENTS"
        case .productExact: "PRODUCT_EXACT"
        case .productSimilar: "PRODUCT_SIMILAR"
        case .productSubstitutes: "PRODUCT_SUBSTITUTES"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetMatchTypeFilter {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case broad
        case exact
        case keywordsCloseMatch
        case keywordsLooseMatch
        case phrase
        case productComplements
        case productExact
        case productSimilar
        case productSubstitutes
        case other(String)
    }
}

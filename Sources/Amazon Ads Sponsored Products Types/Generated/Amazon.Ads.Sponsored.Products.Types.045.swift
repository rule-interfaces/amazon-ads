public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetMatchTypeFilter: Hashable, Sendable, JSON.Coded {
        public var include: [Amazon.Ads.Sponsored.Products.TargetMatchTypeFilter.Include]

        public init(include: [Amazon.Ads.Sponsored.Products.TargetMatchTypeFilter.Include]) {
            self.include = include
        }
    }
}

extension Amazon.Ads.Sponsored.Products.TargetMatchTypeFilter.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BROAD": .broad
            case "EXACT": .exact
            case "KEYWORDS_CLOSE_MATCH": .keywordsCloseMatch
            case "KEYWORDS_LOOSE_MATCH": .keywordsLooseMatch
            case "KEYWORDS_RELATED_TO_GIFTS": .keywordsRelatedToGifts
            case "KEYWORDS_RELATED_TO_PEER_BRANDS_PRODUCT_CATEGORY": .keywordsRelatedToPeerBrandsProductCategory
            case "KEYWORDS_RELATED_TO_PRIME_DAY": .keywordsRelatedToPrimeDay
            case "KEYWORDS_RELATED_TO_YOUR_BRAND": .keywordsRelatedToYourBrand
            case "KEYWORDS_RELATED_TO_YOUR_PRODUCT_CATEGORY": .keywordsRelatedToYourProductCategory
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
        case .keywordsRelatedToGifts: "KEYWORDS_RELATED_TO_GIFTS"
        case .keywordsRelatedToPeerBrandsProductCategory: "KEYWORDS_RELATED_TO_PEER_BRANDS_PRODUCT_CATEGORY"
        case .keywordsRelatedToPrimeDay: "KEYWORDS_RELATED_TO_PRIME_DAY"
        case .keywordsRelatedToYourBrand: "KEYWORDS_RELATED_TO_YOUR_BRAND"
        case .keywordsRelatedToYourProductCategory: "KEYWORDS_RELATED_TO_YOUR_PRODUCT_CATEGORY"
        case .phrase: "PHRASE"
        case .productComplements: "PRODUCT_COMPLEMENTS"
        case .productExact: "PRODUCT_EXACT"
        case .productSimilar: "PRODUCT_SIMILAR"
        case .productSubstitutes: "PRODUCT_SUBSTITUTES"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.TargetMatchTypeFilter {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case broad
        case exact
        case keywordsCloseMatch
        case keywordsLooseMatch
        case keywordsRelatedToGifts
        case keywordsRelatedToPeerBrandsProductCategory
        case keywordsRelatedToPrimeDay
        case keywordsRelatedToYourBrand
        case keywordsRelatedToYourProductCategory
        case phrase
        case productComplements
        case productExact
        case productSimilar
        case productSubstitutes
        case other(String)
    }
}

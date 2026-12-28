import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public var matchType: Amazon.Ads.Sponsored.Products.CreateThemeTarget.MatchType

        public init(matchType: Amazon.Ads.Sponsored.Products.CreateThemeTarget.MatchType) {
            self.matchType = matchType
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateThemeTarget.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEYWORDS_CLOSE_MATCH": .keywordsCloseMatch
            case "KEYWORDS_LOOSE_MATCH": .keywordsLooseMatch
            case "KEYWORDS_RELATED_TO_GIFTS": .keywordsRelatedToGifts
            case "KEYWORDS_RELATED_TO_PEER_BRANDS_PRODUCT_CATEGORY": .keywordsRelatedToPeerBrandsProductCategory
            case "KEYWORDS_RELATED_TO_PRIME_DAY": .keywordsRelatedToPrimeDay
            case "KEYWORDS_RELATED_TO_YOUR_BRAND": .keywordsRelatedToYourBrand
            case "KEYWORDS_RELATED_TO_YOUR_PRODUCT_CATEGORY": .keywordsRelatedToYourProductCategory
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
        case .keywordsRelatedToGifts: "KEYWORDS_RELATED_TO_GIFTS"
        case .keywordsRelatedToPeerBrandsProductCategory: "KEYWORDS_RELATED_TO_PEER_BRANDS_PRODUCT_CATEGORY"
        case .keywordsRelatedToPrimeDay: "KEYWORDS_RELATED_TO_PRIME_DAY"
        case .keywordsRelatedToYourBrand: "KEYWORDS_RELATED_TO_YOUR_BRAND"
        case .keywordsRelatedToYourProductCategory: "KEYWORDS_RELATED_TO_YOUR_PRODUCT_CATEGORY"
        case .productComplements: "PRODUCT_COMPLEMENTS"
        case .productSubstitutes: "PRODUCT_SUBSTITUTES"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateThemeTarget {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keywordsCloseMatch
        case keywordsLooseMatch
        case keywordsRelatedToGifts
        case keywordsRelatedToPeerBrandsProductCategory
        case keywordsRelatedToPrimeDay
        case keywordsRelatedToYourBrand
        case keywordsRelatedToYourProductCategory
        case productComplements
        case productSubstitutes
        case other(String)
    }
}

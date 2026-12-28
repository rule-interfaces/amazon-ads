public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetMatchTypeFilter: Hashable, Sendable, JSON.Coded {
        public var include: [Amazon.Ads.Sponsored.Brands.TargetMatchTypeFilter.Include]

        public init(include: [Amazon.Ads.Sponsored.Brands.TargetMatchTypeFilter.Include]) {
            self.include = include
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.TargetMatchTypeFilter.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BROAD": .broad
            case "EXACT": .exact
            case "KEYWORDS_RELATED_TO_YOUR_BRAND": .keywordsRelatedToYourBrand
            case "KEYWORDS_RELATED_TO_YOUR_LANDING_PAGES": .keywordsRelatedToYourLandingPages
            case "PHRASE": .phrase
            case "PRODUCT_EXACT": .productExact
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .broad: "BROAD"
        case .exact: "EXACT"
        case .keywordsRelatedToYourBrand: "KEYWORDS_RELATED_TO_YOUR_BRAND"
        case .keywordsRelatedToYourLandingPages: "KEYWORDS_RELATED_TO_YOUR_LANDING_PAGES"
        case .phrase: "PHRASE"
        case .productExact: "PRODUCT_EXACT"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.TargetMatchTypeFilter {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case broad
        case exact
        case keywordsRelatedToYourBrand
        case keywordsRelatedToYourLandingPages
        case phrase
        case productExact
        case other(String)
    }
}

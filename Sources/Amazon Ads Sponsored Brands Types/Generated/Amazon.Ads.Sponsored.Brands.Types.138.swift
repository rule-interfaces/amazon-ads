import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public var matchType: Amazon.Ads.Sponsored.Brands.CreateThemeTarget.MatchType

        public init(matchType: Amazon.Ads.Sponsored.Brands.CreateThemeTarget.MatchType) {
            self.matchType = matchType
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateThemeTarget.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEYWORDS_RELATED_TO_YOUR_BRAND": .keywordsRelatedToYourBrand
            case "KEYWORDS_RELATED_TO_YOUR_LANDING_PAGES": .keywordsRelatedToYourLandingPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keywordsRelatedToYourBrand: "KEYWORDS_RELATED_TO_YOUR_BRAND"
        case .keywordsRelatedToYourLandingPages: "KEYWORDS_RELATED_TO_YOUR_LANDING_PAGES"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateThemeTarget {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keywordsRelatedToYourBrand
        case keywordsRelatedToYourLandingPages
        case other(String)
    }
}

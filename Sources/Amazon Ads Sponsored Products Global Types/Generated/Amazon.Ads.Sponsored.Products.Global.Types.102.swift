import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateKeywordTarget: Hashable, Sendable, JSON.Coded {
        public var keyword: String
        @Named("matchType")
        public var matchType: Amazon.Ads.Sponsored.Products.Global.CreateKeywordTarget.MatchType
        @Named("nativeLanguageKeyword")
        public var nativeLanguageKeyword: String?
        @Named("nativeLanguageLocale")
        public var nativeLanguageLocale: String?

        public init(keyword: String, matchType: Amazon.Ads.Sponsored.Products.Global.CreateKeywordTarget.MatchType, nativeLanguageKeyword: String? = nil, nativeLanguageLocale: String? = nil) {
            self.keyword = keyword
            self.matchType = matchType
            self.nativeLanguageKeyword = nativeLanguageKeyword
            self.nativeLanguageLocale = nativeLanguageLocale
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateKeywordTarget.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BROAD": .broad
            case "EXACT": .exact
            case "PHRASE": .phrase
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .broad: "BROAD"
        case .exact: "EXACT"
        case .phrase: "PHRASE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateKeywordTarget {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case broad
        case exact
        case phrase
        case other(String)
    }
}

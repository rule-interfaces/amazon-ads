import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordTarget: Hashable, Sendable, JSON.Coded {
        public var keyword: String
        @Named("matchType")
        public let matchType: Amazon.Ads.DSP.KeywordTarget.MatchType

        public init(keyword: String) {
            self.keyword = keyword
            self.matchType = .broad
        }

        private init(keyword: String, matchType: Amazon.Ads.DSP.KeywordTarget.MatchType) {
            self.keyword = keyword
            self.matchType = matchType
        }
    }
}

extension Amazon.Ads.DSP.KeywordTarget.MatchType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.KeywordTarget {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case broad = "BROAD"
    }
}

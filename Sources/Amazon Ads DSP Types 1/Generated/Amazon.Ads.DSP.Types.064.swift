import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateKeywordTarget: Hashable, Sendable, JSON.Coded {
        public var keyword: String
        @Named("matchType")
        public let matchType: Amazon.Ads.DSP.CreateKeywordTarget.MatchType

        public init(keyword: String) {
            self.keyword = keyword
            self.matchType = .broad
        }

        private init(keyword: String, matchType: Amazon.Ads.DSP.CreateKeywordTarget.MatchType) {
            self.keyword = keyword
            self.matchType = matchType
        }
    }
}

extension Amazon.Ads.DSP.CreateKeywordTarget.MatchType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.CreateKeywordTarget {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case broad = "BROAD"
    }
}

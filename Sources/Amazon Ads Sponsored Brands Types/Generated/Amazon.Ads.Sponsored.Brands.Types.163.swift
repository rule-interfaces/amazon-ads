public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RejectedKeyword: Hashable, Sendable, JSON.Coded {
        public var keyword: String
        public var reason: String

        public init(keyword: String, reason: String) {
            self.keyword = keyword
            self.reason = reason
        }
    }
}

public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordReservationValidationCreate: Hashable, Sendable, JSON.Coded {
        public var keyword: String

        public init(keyword: String) {
            self.keyword = keyword
        }
    }
}

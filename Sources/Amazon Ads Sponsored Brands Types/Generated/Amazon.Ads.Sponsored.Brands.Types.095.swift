public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        public var index: Int32
        public var recommendation: Amazon.Ads.Sponsored.Brands.Recommendation

        public init(index: Int32, recommendation: Amazon.Ads.Sponsored.Brands.Recommendation) {
            self.index = index
            self.recommendation = recommendation
        }
    }
}

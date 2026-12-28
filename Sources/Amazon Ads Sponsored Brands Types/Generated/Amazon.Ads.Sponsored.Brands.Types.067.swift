import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationTypeSuccessResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        @Named("recommendationTypes")
        public var recommendationTypes: [Amazon.Ads.Sponsored.Brands.RecommendationType]?

        public init(nextToken: String? = nil, recommendationTypes: [Amazon.Ads.Sponsored.Brands.RecommendationType]? = nil) {
            self.nextToken = nextToken
            self.recommendationTypes = recommendationTypes
        }
    }
}

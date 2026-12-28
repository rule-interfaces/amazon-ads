import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationCreate: Hashable, Sendable, JSON.Coded {
        @Named("recommendationType")
        public var recommendationType: String
        @Named("recommendationTypeDetails")
        public var recommendationTypeDetails: Amazon.Ads.Sponsored.Brands.RecommendationCreate.RecommendationTypeDetails?

        public init(recommendationType: String, recommendationTypeDetails: Amazon.Ads.Sponsored.Brands.RecommendationCreate.RecommendationTypeDetails? = nil) {
            self.recommendationType = recommendationType
            self.recommendationTypeDetails = recommendationTypeDetails
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.RecommendationCreate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationTypeDetails: Hashable, Sendable, JSON.Coded {
        @Named("brandedKeywordRecommendationTypeDetails")
        public var brandedKeywordRecommendationTypeDetails: Amazon.Ads.Sponsored.Brands.CreateBrandedKeywordRecommendationTypeDetails

        public init(brandedKeywordRecommendationTypeDetails: Amazon.Ads.Sponsored.Brands.CreateBrandedKeywordRecommendationTypeDetails) {
            self.brandedKeywordRecommendationTypeDetails = brandedKeywordRecommendationTypeDetails
        }
    }
}

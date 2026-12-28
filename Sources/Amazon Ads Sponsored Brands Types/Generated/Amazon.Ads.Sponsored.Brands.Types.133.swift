import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recommendation: Hashable, Sendable, JSON.Coded {
        @Named("recommendationId")
        public var recommendationId: String
        @Named("recommendationType")
        public var recommendationType: String
        @Named("recommendedObjects")
        public var recommendedObjects: [Amazon.Ads.Sponsored.Brands.RecommendedObject]
        @Named("recommendationTypeDetails")
        public var recommendationTypeDetails: Amazon.Ads.Sponsored.Brands.Recommendation.RecommendationTypeDetails?

        public init(
            recommendationId: String,
            recommendationType: String,
            recommendedObjects: [Amazon.Ads.Sponsored.Brands.RecommendedObject],
            recommendationTypeDetails: Amazon.Ads.Sponsored.Brands.Recommendation.RecommendationTypeDetails? = nil
        ) {
            self.recommendationId = recommendationId
            self.recommendationType = recommendationType
            self.recommendedObjects = recommendedObjects
            self.recommendationTypeDetails = recommendationTypeDetails
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.Recommendation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationTypeDetails: Hashable, Sendable, JSON.Coded {
        @Named("brandedKeywordRecommendationTypeDetails")
        public var brandedKeywordRecommendationTypeDetails: Amazon.Ads.Sponsored.Brands.BrandedKeywordRecommendationTypeDetails

        public init(brandedKeywordRecommendationTypeDetails: Amazon.Ads.Sponsored.Brands.BrandedKeywordRecommendationTypeDetails) {
            self.brandedKeywordRecommendationTypeDetails = brandedKeywordRecommendationTypeDetails
        }
    }
}

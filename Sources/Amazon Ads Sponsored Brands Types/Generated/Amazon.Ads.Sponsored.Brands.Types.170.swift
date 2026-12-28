import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandedKeywordRecommendationTypeDetails: Hashable, Sendable, JSON.Coded {
        @Named("brandAlternateId")
        public var brandAlternateId: [Amazon.Ads.Sponsored.Brands.BrandAlternateId]
        @Named("brandIds")
        public var brandIds: [String]?

        public init(brandAlternateId: [Amazon.Ads.Sponsored.Brands.BrandAlternateId], brandIds: [String]? = nil) {
            self.brandAlternateId = brandAlternateId
            self.brandIds = brandIds
        }
    }
}

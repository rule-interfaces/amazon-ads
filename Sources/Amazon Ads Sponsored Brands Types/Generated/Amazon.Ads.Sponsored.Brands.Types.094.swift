import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBrandedKeywordRecommendationTypeDetails: Hashable, Sendable, JSON.Coded {
        @Named("brandAlternateId")
        public var brandAlternateId: [Amazon.Ads.Sponsored.Brands.CreateBrandAlternateId]
        @Named("brandIds")
        public var brandIds: [String]?

        public init(brandAlternateId: [Amazon.Ads.Sponsored.Brands.CreateBrandAlternateId], brandIds: [String]? = nil) {
            self.brandAlternateId = brandAlternateId
            self.brandIds = brandIds
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendedObject: Hashable, Sendable, JSON.Coded {
        @Named("recommendedObjectSettings")
        public var recommendedObjectSettings: Amazon.Ads.Sponsored.Brands.RecommendedObject.RecommendedObjectSettings?

        public init(recommendedObjectSettings: Amazon.Ads.Sponsored.Brands.RecommendedObject.RecommendedObjectSettings? = nil) {
            self.recommendedObjectSettings = recommendedObjectSettings
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.RecommendedObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendedObjectSettings: Hashable, Sendable, JSON.Coded {
        @Named("brandedKeywordList")
        public var brandedKeywordList: Amazon.Ads.Sponsored.Brands.BrandedKeywordList

        public init(brandedKeywordList: Amazon.Ads.Sponsored.Brands.BrandedKeywordList) {
            self.brandedKeywordList = brandedKeywordList
        }
    }
}

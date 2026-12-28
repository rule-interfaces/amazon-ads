import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandedKeywordList: Hashable, Sendable, JSON.Coded {
        @Named("associatedBrandIds")
        public var associatedBrandIds: [String]?
        @Named("brandedKeyword")
        public var brandedKeyword: [Amazon.Ads.Sponsored.Brands.BrandedKeyword]?

        public init(associatedBrandIds: [String]? = nil, brandedKeyword: [Amazon.Ads.Sponsored.Brands.BrandedKeyword]? = nil) {
            self.associatedBrandIds = associatedBrandIds
            self.brandedKeyword = brandedKeyword
        }
    }
}

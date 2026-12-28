import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandedKeyword: Hashable, Sendable, JSON.Coded {
        @Named("brandAlternateId")
        public var brandAlternateId: Amazon.Ads.Sponsored.Brands.BrandAlternateId
        public var keyword: String

        public init(brandAlternateId: Amazon.Ads.Sponsored.Brands.BrandAlternateId, keyword: String) {
            self.brandAlternateId = brandAlternateId
            self.keyword = keyword
        }
    }
}

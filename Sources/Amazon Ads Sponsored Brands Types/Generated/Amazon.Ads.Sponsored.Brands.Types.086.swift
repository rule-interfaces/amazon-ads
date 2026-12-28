import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandedKeywordsPricingMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        @Named("brandedKeywordsPricing")
        public var brandedKeywordsPricing: Amazon.Ads.Sponsored.Brands.BrandedKeywordsPricing
        public var index: Int32

        public init(brandedKeywordsPricing: Amazon.Ads.Sponsored.Brands.BrandedKeywordsPricing, index: Int32) {
            self.brandedKeywordsPricing = brandedKeywordsPricing
            self.index = index
        }
    }
}

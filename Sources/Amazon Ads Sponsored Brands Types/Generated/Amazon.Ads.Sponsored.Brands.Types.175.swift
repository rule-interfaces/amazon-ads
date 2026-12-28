import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryRefinement")
        public var productCategoryRefinement: Amazon.Ads.Sponsored.Brands.ProductCategoryRefinementValue

        public init(productCategoryRefinement: Amazon.Ads.Sponsored.Brands.ProductCategoryRefinementValue) {
            self.productCategoryRefinement = productCategoryRefinement
        }
    }
}

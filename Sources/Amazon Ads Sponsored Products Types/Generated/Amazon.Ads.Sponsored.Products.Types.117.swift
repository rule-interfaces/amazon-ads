import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductCategoryRefinementValue: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryRefinement")
        public var productCategoryRefinement: Amazon.Ads.Sponsored.Products.CreateProductCategoryRefinement

        public init(productCategoryRefinement: Amazon.Ads.Sponsored.Products.CreateProductCategoryRefinement) {
            self.productCategoryRefinement = productCategoryRefinement
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryRefinement")
        public var productCategoryRefinement: Amazon.Ads.Sponsored.Products.ProductCategoryRefinementValue

        public init(productCategoryRefinement: Amazon.Ads.Sponsored.Products.ProductCategoryRefinementValue) {
            self.productCategoryRefinement = productCategoryRefinement
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryRefinement")
        public var productCategoryRefinement: Amazon.Ads.Sponsored.Products.Global.ProductCategoryRefinementValue
        @Named("productGenreRefinement")
        public var productGenreRefinement: Amazon.Ads.Sponsored.Products.Global.ProductGenreRefinement?

        public init(
            productCategoryRefinement: Amazon.Ads.Sponsored.Products.Global.ProductCategoryRefinementValue,
            productGenreRefinement: Amazon.Ads.Sponsored.Products.Global.ProductGenreRefinement? = nil
        ) {
            self.productCategoryRefinement = productCategoryRefinement
            self.productGenreRefinement = productGenreRefinement
        }
    }
}

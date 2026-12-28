import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryRefinement")
        public var productCategoryRefinement: Amazon.Ads.Sponsored.Products.Global.CreateProductCategoryRefinementValue
        @Named("productGenreRefinement")
        public var productGenreRefinement: Amazon.Ads.Sponsored.Products.Global.CreateProductGenreRefinement?

        public init(
            productCategoryRefinement: Amazon.Ads.Sponsored.Products.Global.CreateProductCategoryRefinementValue,
            productGenreRefinement: Amazon.Ads.Sponsored.Products.Global.CreateProductGenreRefinement? = nil
        ) {
            self.productCategoryRefinement = productCategoryRefinement
            self.productGenreRefinement = productGenreRefinement
        }
    }
}

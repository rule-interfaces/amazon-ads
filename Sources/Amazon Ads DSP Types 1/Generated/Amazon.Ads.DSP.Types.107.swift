import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductCategoryRefinementValue: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryRefinement")
        public var productCategoryRefinement: Amazon.Ads.DSP.CreateProductCategoryRefinement?

        public init(productCategoryRefinement: Amazon.Ads.DSP.CreateProductCategoryRefinement? = nil) {
            self.productCategoryRefinement = productCategoryRefinement
        }
    }
}

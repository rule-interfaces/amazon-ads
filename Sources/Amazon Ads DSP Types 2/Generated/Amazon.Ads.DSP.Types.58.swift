public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryRefinementValue: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryRefinement")
        public var productCategoryRefinement: Amazon.Ads.DSP.ProductCategoryRefinement?

        public init(productCategoryRefinement: Amazon.Ads.DSP.ProductCategoryRefinement? = nil) {
            self.productCategoryRefinement = productCategoryRefinement
        }
    }
}

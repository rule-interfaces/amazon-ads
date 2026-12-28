public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryRefinement")
        public var productCategoryRefinement: Amazon.Ads.DSP.ProductCategoryRefinementValue
        @Named("matchType")
        public var matchType: String?

        public init(productCategoryRefinement: Amazon.Ads.DSP.ProductCategoryRefinementValue, matchType: String? = nil) {
            self.productCategoryRefinement = productCategoryRefinement
            self.matchType = matchType
        }
    }
}

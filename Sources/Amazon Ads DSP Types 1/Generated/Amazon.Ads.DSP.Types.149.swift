import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductCategoryRefinement: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryId")
        public var productCategoryId: String?

        public init(productCategoryId: String? = nil) {
            self.productCategoryId = productCategoryId
        }
    }
}

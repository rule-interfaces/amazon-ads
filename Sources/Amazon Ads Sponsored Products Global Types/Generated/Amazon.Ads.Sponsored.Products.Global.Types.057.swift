import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAdSettings: Hashable, Sendable, JSON.Coded {
        @Named("productAttributeSetRefinementConfigurationId")
        public var productAttributeSetRefinementConfigurationId: String?

        public init(productAttributeSetRefinementConfigurationId: String? = nil) {
            self.productAttributeSetRefinementConfigurationId = productAttributeSetRefinementConfigurationId
        }
    }
}

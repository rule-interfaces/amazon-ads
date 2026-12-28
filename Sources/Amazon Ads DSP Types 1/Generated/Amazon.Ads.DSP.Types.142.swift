import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAdvertisedProducts: Hashable, Sendable, JSON.Coded {
        @Named("productId")
        public var productId: String?
        @Named("productIdType")
        public var productIdType: String?

        public init(productId: String? = nil, productIdType: String? = nil) {
            self.productId = productId
            self.productIdType = productIdType
        }
    }
}

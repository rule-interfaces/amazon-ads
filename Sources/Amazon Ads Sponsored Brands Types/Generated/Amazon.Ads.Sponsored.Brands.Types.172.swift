import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductValue: Hashable, Sendable, JSON.Coded {
        @Named("productId")
        public var productId: String?

        public init(productId: String? = nil) {
            self.productId = productId
        }
    }
}

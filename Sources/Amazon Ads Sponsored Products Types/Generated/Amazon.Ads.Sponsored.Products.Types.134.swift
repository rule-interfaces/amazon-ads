import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductValue: Hashable, Sendable, JSON.Coded {
        @Named("productId")
        public var productId: String

        public init(productId: String) {
            self.productId = productId
        }
    }
}

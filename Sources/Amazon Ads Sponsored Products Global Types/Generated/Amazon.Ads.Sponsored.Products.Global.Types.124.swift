import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductGenreRefinement: Hashable, Sendable, JSON.Coded {
        @Named("productGenreId")
        public var productGenreId: String

        public init(productGenreId: String) {
            self.productGenreId = productGenreId
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductGenreRefinement: Hashable, Sendable, JSON.Coded {
        @Named("productGenreId")
        public var productGenreId: String
        @Named("productGenreIdResolved")
        public var productGenreIdResolved: String?

        public init(productGenreId: String, productGenreIdResolved: String? = nil) {
            self.productGenreId = productGenreId
            self.productGenreIdResolved = productGenreIdResolved
        }
    }
}

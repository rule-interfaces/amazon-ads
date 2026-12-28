import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductCategoryRefinement: Hashable, Sendable, JSON.Coded {
        @Named("productBrandId")
        public var productBrandId: String?
        @Named("productCategoryId")
        public var productCategoryId: String?
        @Named("productPriceGreaterThan")
        public var productPriceGreaterThan: Double?
        @Named("productPriceLessThan")
        public var productPriceLessThan: Double?
        @Named("productRatingGreaterThan")
        public var productRatingGreaterThan: Double?
        @Named("productRatingLessThan")
        public var productRatingLessThan: Double?

        public init(
            productBrandId: String? = nil,
            productCategoryId: String? = nil,
            productPriceGreaterThan: Double? = nil,
            productPriceLessThan: Double? = nil,
            productRatingGreaterThan: Double? = nil,
            productRatingLessThan: Double? = nil
        ) {
            self.productBrandId = productBrandId
            self.productCategoryId = productCategoryId
            self.productPriceGreaterThan = productPriceGreaterThan
            self.productPriceLessThan = productPriceLessThan
            self.productRatingGreaterThan = productRatingGreaterThan
            self.productRatingLessThan = productRatingLessThan
        }
    }
}

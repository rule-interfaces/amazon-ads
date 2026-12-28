import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductCategoryRefinement: Hashable, Sendable, JSON.Coded {
        @Named("productAgeRangeId")
        public var productAgeRangeId: String?
        @Named("productBrandId")
        public var productBrandId: String?
        @Named("productCategoryId")
        public var productCategoryId: String?
        @Named("productGenreId")
        public var productGenreId: String?
        @Named("productPriceGreaterThan")
        public var productPriceGreaterThan: Double?
        @Named("productPriceLessThan")
        public var productPriceLessThan: Double?
        @Named("productPrimeShippingEligible")
        public var productPrimeShippingEligible: Bool?
        @Named("productRatingGreaterThan")
        public var productRatingGreaterThan: Double?
        @Named("productRatingLessThan")
        public var productRatingLessThan: Double?

        public init(
            productAgeRangeId: String? = nil,
            productBrandId: String? = nil,
            productCategoryId: String? = nil,
            productGenreId: String? = nil,
            productPriceGreaterThan: Double? = nil,
            productPriceLessThan: Double? = nil,
            productPrimeShippingEligible: Bool? = nil,
            productRatingGreaterThan: Double? = nil,
            productRatingLessThan: Double? = nil
        ) {
            self.productAgeRangeId = productAgeRangeId
            self.productBrandId = productBrandId
            self.productCategoryId = productCategoryId
            self.productGenreId = productGenreId
            self.productPriceGreaterThan = productPriceGreaterThan
            self.productPriceLessThan = productPriceLessThan
            self.productPrimeShippingEligible = productPrimeShippingEligible
            self.productRatingGreaterThan = productRatingGreaterThan
            self.productRatingLessThan = productRatingLessThan
        }
    }
}

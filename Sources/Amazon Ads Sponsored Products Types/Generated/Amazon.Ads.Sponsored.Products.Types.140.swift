import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryRefinement: Hashable, Sendable, JSON.Coded {
        @Named("productAgeRangeId")
        public var productAgeRangeId: String?
        @Named("productAgeRangeIdResolved")
        public var productAgeRangeIdResolved: String?
        @Named("productBrandId")
        public var productBrandId: String?
        @Named("productBrandIdResolved")
        public var productBrandIdResolved: String?
        @Named("productCategoryId")
        public var productCategoryId: String?
        @Named("productCategoryIdResolved")
        public var productCategoryIdResolved: String?
        @Named("productGenreId")
        public var productGenreId: String?
        @Named("productGenreIdResolved")
        public var productGenreIdResolved: String?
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
            productAgeRangeIdResolved: String? = nil,
            productBrandId: String? = nil,
            productBrandIdResolved: String? = nil,
            productCategoryId: String? = nil,
            productCategoryIdResolved: String? = nil,
            productGenreId: String? = nil,
            productGenreIdResolved: String? = nil,
            productPriceGreaterThan: Double? = nil,
            productPriceLessThan: Double? = nil,
            productPrimeShippingEligible: Bool? = nil,
            productRatingGreaterThan: Double? = nil,
            productRatingLessThan: Double? = nil
        ) {
            self.productAgeRangeId = productAgeRangeId
            self.productAgeRangeIdResolved = productAgeRangeIdResolved
            self.productBrandId = productBrandId
            self.productBrandIdResolved = productBrandIdResolved
            self.productCategoryId = productCategoryId
            self.productCategoryIdResolved = productCategoryIdResolved
            self.productGenreId = productGenreId
            self.productGenreIdResolved = productGenreIdResolved
            self.productPriceGreaterThan = productPriceGreaterThan
            self.productPriceLessThan = productPriceLessThan
            self.productPrimeShippingEligible = productPrimeShippingEligible
            self.productRatingGreaterThan = productRatingGreaterThan
            self.productRatingLessThan = productRatingLessThan
        }
    }
}

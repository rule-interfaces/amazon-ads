public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordReservationValidationMultiStatusResponse: Hashable, Sendable, JSON.Coded {
        public var error: [Amazon.Ads.Sponsored.Brands.IndexedErrors]?
        public var success: [Amazon.Ads.Sponsored.Brands.KeywordReservationValidationMultiStatusSuccess]?

        public init(error: [Amazon.Ads.Sponsored.Brands.IndexedErrors]? = nil, success: [Amazon.Ads.Sponsored.Brands.KeywordReservationValidationMultiStatusSuccess]? = nil) {
            self.error = error
            self.success = success
        }
    }
}

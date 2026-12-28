import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordReservationValidationMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        public var index: Int32
        @Named("keywordReservationValidation")
        public var keywordReservationValidation: Amazon.Ads.Sponsored.Brands.KeywordReservationValidation

        public init(index: Int32, keywordReservationValidation: Amazon.Ads.Sponsored.Brands.KeywordReservationValidation) {
            self.index = index
            self.keywordReservationValidation = keywordReservationValidation
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordReservationValidation: Hashable, Sendable, JSON.Coded {
        @Named("isReservable")
        public var isReservable: Bool
        public var keyword: String
        @Named("keywordReservationValidationId")
        public var keywordReservationValidationId: String
        @Named("reservationRejectedReason")
        public var reservationRejectedReason: String?

        public init(isReservable: Bool, keyword: String, keywordReservationValidationId: String, reservationRejectedReason: String? = nil) {
            self.isReservable = isReservable
            self.keyword = keyword
            self.keywordReservationValidationId = keywordReservationValidationId
            self.reservationRejectedReason = reservationRejectedReason
        }
    }
}

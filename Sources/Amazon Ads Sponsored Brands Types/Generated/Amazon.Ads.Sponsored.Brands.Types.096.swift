import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservedTargetPricingMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        public var index: Int32
        @Named("reservedTargetPricing")
        public var reservedTargetPricing: Amazon.Ads.Sponsored.Brands.ReservedTargetPricing

        public init(index: Int32, reservedTargetPricing: Amazon.Ads.Sponsored.Brands.ReservedTargetPricing) {
            self.index = index
            self.reservedTargetPricing = reservedTargetPricing
        }
    }
}

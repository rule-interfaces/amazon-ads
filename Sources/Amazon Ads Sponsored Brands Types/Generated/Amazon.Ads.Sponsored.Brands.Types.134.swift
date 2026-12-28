import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservedTargetPricing: Hashable, Sendable, JSON.Coded {
        @Named("targetPricingId")
        public var targetPricingId: String

        public init(targetPricingId: String) {
            self.targetPricingId = targetPricingId
        }
    }
}

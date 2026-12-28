import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCreativeBidAdjustment: Hashable, Sendable, JSON.Coded {
        public var percentage: Int32
        @Named("creativeType")
        public var creativeType: String?

        public init(percentage: Int32, creativeType: String? = nil) {
            self.percentage = percentage
            self.creativeType = creativeType
        }
    }
}

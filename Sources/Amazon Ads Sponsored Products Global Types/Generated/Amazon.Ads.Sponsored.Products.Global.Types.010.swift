import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupMultiStatusResponseWithPartialErrors: Hashable, Sendable, JSON.Coded {
        public var error: [Amazon.Ads.Sponsored.Products.Global.IndexedErrors]?
        @Named("partialSuccess")
        public var partialSuccess: [Amazon.Ads.Sponsored.Products.Global.AdGroupPartialIndex]?
        public var success: [Amazon.Ads.Sponsored.Products.Global.AdGroupMultiStatusSuccess]?

        public init(
            error: [Amazon.Ads.Sponsored.Products.Global.IndexedErrors]? = nil,
            partialSuccess: [Amazon.Ads.Sponsored.Products.Global.AdGroupPartialIndex]? = nil,
            success: [Amazon.Ads.Sponsored.Products.Global.AdGroupMultiStatusSuccess]? = nil
        ) {
            self.error = error
            self.partialSuccess = partialSuccess
            self.success = success
        }
    }
}

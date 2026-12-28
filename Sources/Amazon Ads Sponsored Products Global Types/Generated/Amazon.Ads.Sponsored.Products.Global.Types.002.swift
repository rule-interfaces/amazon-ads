import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdExtensionMultiStatusResponseWithPartialErrors: Hashable, Sendable, JSON.Coded {
        public var error: [Amazon.Ads.Sponsored.Products.Global.IndexedErrors]?
        @Named("partialSuccess")
        public var partialSuccess: [Amazon.Ads.Sponsored.Products.Global.AdExtensionPartialIndex]?
        public var success: [Amazon.Ads.Sponsored.Products.Global.AdExtensionMultiStatusSuccess]?

        public init(
            error: [Amazon.Ads.Sponsored.Products.Global.IndexedErrors]? = nil,
            partialSuccess: [Amazon.Ads.Sponsored.Products.Global.AdExtensionPartialIndex]? = nil,
            success: [Amazon.Ads.Sponsored.Products.Global.AdExtensionMultiStatusSuccess]? = nil
        ) {
            self.error = error
            self.partialSuccess = partialSuccess
            self.success = success
        }
    }
}

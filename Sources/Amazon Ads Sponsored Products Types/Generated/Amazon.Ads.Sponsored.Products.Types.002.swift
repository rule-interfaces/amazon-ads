public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdExtensionMultiStatusResponse: Hashable, Sendable, JSON.Coded {
        public var error: [Amazon.Ads.Sponsored.Products.IndexedErrors]?
        public var success: [Amazon.Ads.Sponsored.Products.AdExtensionMultiStatusSuccess]?

        public init(error: [Amazon.Ads.Sponsored.Products.IndexedErrors]? = nil, success: [Amazon.Ads.Sponsored.Products.AdExtensionMultiStatusSuccess]? = nil) {
            self.error = error
            self.success = success
        }
    }
}

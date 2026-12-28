import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdExtensionSuccessResponse: Hashable, Sendable, JSON.Coded {
        @Named("adExtensions")
        public var adExtensions: [Amazon.Ads.Sponsored.Products.AdExtension]?
        @Named("nextToken")
        public var nextToken: String?

        public init(adExtensions: [Amazon.Ads.Sponsored.Products.AdExtension]? = nil, nextToken: String? = nil) {
            self.adExtensions = adExtensions
            self.nextToken = nextToken
        }
    }
}

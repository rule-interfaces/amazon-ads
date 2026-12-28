import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupSuccessResponse: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: [Amazon.Ads.Sponsored.Products.AdGroup]?
        @Named("nextToken")
        public var nextToken: String?

        public init(adGroups: [Amazon.Ads.Sponsored.Products.AdGroup]? = nil, nextToken: String? = nil) {
            self.adGroups = adGroups
            self.nextToken = nextToken
        }
    }
}

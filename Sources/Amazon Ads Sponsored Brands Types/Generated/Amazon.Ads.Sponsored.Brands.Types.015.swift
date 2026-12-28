import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupSuccessResponse: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: [Amazon.Ads.Sponsored.Brands.AdGroup]?
        @Named("nextToken")
        public var nextToken: String?

        public init(adGroups: [Amazon.Ads.Sponsored.Brands.AdGroup]? = nil, nextToken: String? = nil) {
            self.adGroups = adGroups
            self.nextToken = nextToken
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var ads: [Amazon.Ads.Sponsored.Brands.Ad]?
        @Named("nextToken")
        public var nextToken: String?

        public init(ads: [Amazon.Ads.Sponsored.Brands.Ad]? = nil, nextToken: String? = nil) {
            self.ads = ads
            self.nextToken = nextToken
        }
    }
}

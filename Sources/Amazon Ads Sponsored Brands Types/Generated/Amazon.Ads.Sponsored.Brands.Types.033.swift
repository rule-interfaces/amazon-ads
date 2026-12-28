import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertisingDealSuccessResponse: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDeals")
        public var advertisingDeals: [Amazon.Ads.Sponsored.Brands.AdvertisingDeal]?
        @Named("nextToken")
        public var nextToken: String?

        public init(advertisingDeals: [Amazon.Ads.Sponsored.Brands.AdvertisingDeal]? = nil, nextToken: String? = nil) {
            self.advertisingDeals = advertisingDeals
            self.nextToken = nextToken
        }
    }
}

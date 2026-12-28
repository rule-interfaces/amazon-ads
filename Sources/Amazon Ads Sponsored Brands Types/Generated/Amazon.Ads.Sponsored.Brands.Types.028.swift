import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertisingDealTargetSuccessResponse: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDealTargets")
        public var advertisingDealTargets: [Amazon.Ads.Sponsored.Brands.AdvertisingDealTarget]?
        @Named("nextToken")
        public var nextToken: String?

        public init(advertisingDealTargets: [Amazon.Ads.Sponsored.Brands.AdvertisingDealTarget]? = nil, nextToken: String? = nil) {
            self.advertisingDealTargets = advertisingDealTargets
            self.nextToken = nextToken
        }
    }
}

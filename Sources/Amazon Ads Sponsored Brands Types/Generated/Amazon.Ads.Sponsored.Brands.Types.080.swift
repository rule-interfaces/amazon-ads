import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertisingDealTargetMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDealTarget")
        public var advertisingDealTarget: Amazon.Ads.Sponsored.Brands.AdvertisingDealTarget
        public var index: Int32

        public init(advertisingDealTarget: Amazon.Ads.Sponsored.Brands.AdvertisingDealTarget, index: Int32) {
            self.advertisingDealTarget = advertisingDealTarget
            self.index = index
        }
    }
}

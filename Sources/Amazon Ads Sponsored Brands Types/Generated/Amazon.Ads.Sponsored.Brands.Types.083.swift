import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertisingDealMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDeal")
        public var advertisingDeal: Amazon.Ads.Sponsored.Brands.AdvertisingDeal
        public var index: Int32

        public init(advertisingDeal: Amazon.Ads.Sponsored.Brands.AdvertisingDeal, index: Int32) {
            self.advertisingDeal = advertisingDeal
            self.index = index
        }
    }
}

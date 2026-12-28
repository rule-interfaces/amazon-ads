public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        public var ad: Amazon.Ads.Sponsored.Brands.Ad
        public var index: Int32

        @inline(never)
        public init(ad: Amazon.Ads.Sponsored.Brands.Ad, index: Int32) {
            self.ad = ad
            self.index = index
        }
    }
}

public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        public var ad: Amazon.Ads.Sponsored.Products.Ad
        public var index: Int32

        public init(ad: Amazon.Ads.Sponsored.Products.Ad, index: Int32) {
            self.ad = ad
            self.index = index
        }
    }
}

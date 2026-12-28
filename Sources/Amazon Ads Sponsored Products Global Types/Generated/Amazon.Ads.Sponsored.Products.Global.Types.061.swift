public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdPartialIndex: Hashable, Sendable, JSON.Coded {
        public var ad: Amazon.Ads.Sponsored.Products.Global.Ad
        public var errors: [Amazon.Ads.Sponsored.Products.Global.Error]
        public var index: Int32

        public init(ad: Amazon.Ads.Sponsored.Products.Global.Ad, errors: [Amazon.Ads.Sponsored.Products.Global.Error], index: Int32) {
            self.ad = ad
            self.errors = errors
            self.index = index
        }
    }
}

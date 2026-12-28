import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupPartialIndex: Hashable, Sendable, JSON.Coded {
        @Named("adGroup")
        public var adGroup: Amazon.Ads.Sponsored.Products.Global.AdGroup
        public var errors: [Amazon.Ads.Sponsored.Products.Global.Error]
        public var index: Int32

        public init(adGroup: Amazon.Ads.Sponsored.Products.Global.AdGroup, errors: [Amazon.Ads.Sponsored.Products.Global.Error], index: Int32) {
            self.adGroup = adGroup
            self.errors = errors
            self.index = index
        }
    }
}

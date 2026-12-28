import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdExtensionPartialIndex: Hashable, Sendable, JSON.Coded {
        @Named("adExtension")
        public var adExtension: Amazon.Ads.Sponsored.Products.Global.AdExtension
        public var errors: [Amazon.Ads.Sponsored.Products.Global.Error]
        public var index: Int32

        public init(adExtension: Amazon.Ads.Sponsored.Products.Global.AdExtension, errors: [Amazon.Ads.Sponsored.Products.Global.Error], index: Int32) {
            self.adExtension = adExtension
            self.errors = errors
            self.index = index
        }
    }
}

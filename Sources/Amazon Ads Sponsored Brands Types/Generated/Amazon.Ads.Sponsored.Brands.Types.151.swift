import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoCollectionSettings: Hashable, Sendable, JSON.Coded {
        @Named("sharedSettings")
        public var sharedSettings: Amazon.Ads.Sponsored.Brands.SharedCollectionSettings
        @Named("productExclusions")
        public var productExclusions: [Amazon.Ads.Sponsored.Brands.AdvertisedProducts]?

        public init(sharedSettings: Amazon.Ads.Sponsored.Brands.SharedCollectionSettings, productExclusions: [Amazon.Ads.Sponsored.Brands.AdvertisedProducts]? = nil) {
            self.sharedSettings = sharedSettings
            self.productExclusions = productExclusions
        }
    }
}

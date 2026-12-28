import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAutoCollectionSettings: Hashable, Sendable, JSON.Coded {
        @Named("sharedSettings")
        public var sharedSettings: Amazon.Ads.Sponsored.Brands.CreateSharedCollectionSettings
        @Named("productExclusions")
        public var productExclusions: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]?

        public init(sharedSettings: Amazon.Ads.Sponsored.Brands.CreateSharedCollectionSettings, productExclusions: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]? = nil) {
            self.sharedSettings = sharedSettings
            self.productExclusions = productExclusions
        }
    }
}

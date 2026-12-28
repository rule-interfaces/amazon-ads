import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAutoCollectionSettings: Hashable, Sendable, JSON.Coded {
        @Named("productExclusions")
        public var productExclusions: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]?
        @Named("sharedSettings")
        public var sharedSettings: Amazon.Ads.Sponsored.Brands.UpdateSharedCollectionSettings?

        public init(productExclusions: [Amazon.Ads.Sponsored.Brands.CreateAdvertisedProducts]? = nil, sharedSettings: Amazon.Ads.Sponsored.Brands.UpdateSharedCollectionSettings? = nil) {
            self.productExclusions = productExclusions
            self.sharedSettings = sharedSettings
        }
    }
}

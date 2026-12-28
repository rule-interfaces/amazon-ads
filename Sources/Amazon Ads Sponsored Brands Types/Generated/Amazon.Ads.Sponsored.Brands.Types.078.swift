import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateComponentCreative: Hashable, Sendable, JSON.Coded {
        @Named("autoCollectionSettings")
        public var autoCollectionSettings: Amazon.Ads.Sponsored.Brands.UpdateAutoCollectionSettings?
        @Named("brandGallerySettings")
        public var brandGallerySettings: Amazon.Ads.Sponsored.Brands.UpdateBrandGallerySettings?
        @Named("manualCollectionSettings")
        public var manualCollectionSettings: Amazon.Ads.Sponsored.Brands.UpdateManualCollectionSettings?
        @Named("productCollectionSettings")
        public var productCollectionSettings: Amazon.Ads.Sponsored.Brands.UpdateProductCollectionSettings?
        @Named("productVideoSettings")
        public var productVideoSettings: Amazon.Ads.Sponsored.Brands.UpdateProductVideoSettings?
        @Named("storeSpotlightSettings")
        public var storeSpotlightSettings: Amazon.Ads.Sponsored.Brands.UpdateStoreSpotlightSettings?

        @inline(never)
        public init(
            autoCollectionSettings: Amazon.Ads.Sponsored.Brands.UpdateAutoCollectionSettings? = nil,
            brandGallerySettings: Amazon.Ads.Sponsored.Brands.UpdateBrandGallerySettings? = nil,
            manualCollectionSettings: Amazon.Ads.Sponsored.Brands.UpdateManualCollectionSettings? = nil,
            productCollectionSettings: Amazon.Ads.Sponsored.Brands.UpdateProductCollectionSettings? = nil,
            productVideoSettings: Amazon.Ads.Sponsored.Brands.UpdateProductVideoSettings? = nil,
            storeSpotlightSettings: Amazon.Ads.Sponsored.Brands.UpdateStoreSpotlightSettings? = nil
        ) {
            self.autoCollectionSettings = autoCollectionSettings
            self.brandGallerySettings = brandGallerySettings
            self.manualCollectionSettings = manualCollectionSettings
            self.productCollectionSettings = productCollectionSettings
            self.productVideoSettings = productVideoSettings
            self.storeSpotlightSettings = storeSpotlightSettings
        }
    }
}

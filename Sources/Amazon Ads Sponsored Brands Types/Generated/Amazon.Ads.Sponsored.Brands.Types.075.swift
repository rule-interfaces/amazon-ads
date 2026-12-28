import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateComponentCreative: Hashable, Sendable, JSON.Coded {
        @Named("autoCollectionSettings")
        public var autoCollectionSettings: Amazon.Ads.Sponsored.Brands.CreateAutoCollectionSettings?
        @Named("brandGallerySettings")
        public var brandGallerySettings: Amazon.Ads.Sponsored.Brands.CreateBrandGallerySettings?
        @Named("manualCollectionSettings")
        public var manualCollectionSettings: Amazon.Ads.Sponsored.Brands.CreateManualCollectionSettings?
        @Named("productCollectionSettings")
        public var productCollectionSettings: Amazon.Ads.Sponsored.Brands.CreateProductCollectionSettings?
        @Named("productVideoSettings")
        public var productVideoSettings: Amazon.Ads.Sponsored.Brands.CreateProductVideoSettings?
        @Named("storeSpotlightSettings")
        public var storeSpotlightSettings: Amazon.Ads.Sponsored.Brands.CreateStoreSpotlightSettings?

        @inline(never)
        public init(
            autoCollectionSettings: Amazon.Ads.Sponsored.Brands.CreateAutoCollectionSettings? = nil,
            brandGallerySettings: Amazon.Ads.Sponsored.Brands.CreateBrandGallerySettings? = nil,
            manualCollectionSettings: Amazon.Ads.Sponsored.Brands.CreateManualCollectionSettings? = nil,
            productCollectionSettings: Amazon.Ads.Sponsored.Brands.CreateProductCollectionSettings? = nil,
            productVideoSettings: Amazon.Ads.Sponsored.Brands.CreateProductVideoSettings? = nil,
            storeSpotlightSettings: Amazon.Ads.Sponsored.Brands.CreateStoreSpotlightSettings? = nil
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

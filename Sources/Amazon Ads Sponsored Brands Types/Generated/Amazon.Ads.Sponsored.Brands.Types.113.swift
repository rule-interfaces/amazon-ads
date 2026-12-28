import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentCreative: Hashable, Sendable, JSON.Coded {
        @Named("autoCollectionSettings")
        public var autoCollectionSettings: Amazon.Ads.Sponsored.Brands.AutoCollectionSettings?
        @Named("brandGallerySettings")
        public var brandGallerySettings: Amazon.Ads.Sponsored.Brands.BrandGallerySettings?
        @Named("manualCollectionSettings")
        public var manualCollectionSettings: Amazon.Ads.Sponsored.Brands.ManualCollectionSettings?
        @Named("productCollectionSettings")
        public var productCollectionSettings: Amazon.Ads.Sponsored.Brands.ProductCollectionSettings?
        @Named("productVideoSettings")
        public var productVideoSettings: Amazon.Ads.Sponsored.Brands.ProductVideoSettings?
        @Named("storeSpotlightSettings")
        public var storeSpotlightSettings: Amazon.Ads.Sponsored.Brands.StoreSpotlightSettings?

        @inline(never)
        public init(
            autoCollectionSettings: Amazon.Ads.Sponsored.Brands.AutoCollectionSettings? = nil,
            brandGallerySettings: Amazon.Ads.Sponsored.Brands.BrandGallerySettings? = nil,
            manualCollectionSettings: Amazon.Ads.Sponsored.Brands.ManualCollectionSettings? = nil,
            productCollectionSettings: Amazon.Ads.Sponsored.Brands.ProductCollectionSettings? = nil,
            productVideoSettings: Amazon.Ads.Sponsored.Brands.ProductVideoSettings? = nil,
            storeSpotlightSettings: Amazon.Ads.Sponsored.Brands.StoreSpotlightSettings? = nil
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

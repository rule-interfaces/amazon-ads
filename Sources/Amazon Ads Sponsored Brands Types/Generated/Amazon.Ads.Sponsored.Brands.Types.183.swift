import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandGalleryCardCreativeElement: Hashable, Sendable, JSON.Coded {
        @Named("customImage")
        public var customImage: Amazon.Ads.Sponsored.Brands.Image
        public var headline: String
        @Named("landingPage")
        public var landingPage: Amazon.Ads.Sponsored.Brands.StoreSpotlightLandingPage

        public init(customImage: Amazon.Ads.Sponsored.Brands.Image, headline: String, landingPage: Amazon.Ads.Sponsored.Brands.StoreSpotlightLandingPage) {
            self.customImage = customImage
            self.headline = headline
            self.landingPage = landingPage
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedCollectionSettings: Hashable, Sendable, JSON.Coded {
        public var brand: String
        @Named("brandLogos")
        public var brandLogos: Amazon.Ads.Sponsored.Brands.Image?
        @Named("moderationStatus")
        public var moderationStatus: Amazon.Ads.Sponsored.Brands.CreativeStatus?

        public init(brand: String, brandLogos: Amazon.Ads.Sponsored.Brands.Image? = nil, moderationStatus: Amazon.Ads.Sponsored.Brands.CreativeStatus? = nil) {
            self.brand = brand
            self.brandLogos = brandLogos
            self.moderationStatus = moderationStatus
        }
    }
}

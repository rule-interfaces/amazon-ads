import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSharedCollectionSettings: Hashable, Sendable, JSON.Coded {
        public var brand: String
        @Named("brandLogos")
        public var brandLogos: Amazon.Ads.Sponsored.Brands.CreateImage?

        public init(brand: String, brandLogos: Amazon.Ads.Sponsored.Brands.CreateImage? = nil) {
            self.brand = brand
            self.brandLogos = brandLogos
        }
    }
}

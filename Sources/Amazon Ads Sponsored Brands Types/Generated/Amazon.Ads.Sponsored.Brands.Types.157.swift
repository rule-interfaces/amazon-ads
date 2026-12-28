import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSharedCollectionSettings: Hashable, Sendable, JSON.Coded {
        public var brand: String?
        @Named("brandLogos")
        public var brandLogos: Amazon.Ads.Sponsored.Brands.UpdateImage?

        public init(brand: String? = nil, brandLogos: Amazon.Ads.Sponsored.Brands.UpdateImage? = nil) {
            self.brand = brand
            self.brandLogos = brandLogos
        }
    }
}

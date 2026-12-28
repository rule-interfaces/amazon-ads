import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandAlternateId: Hashable, Sendable, JSON.Coded {
        @Named("alternateBrandId")
        public var alternateBrandId: String
        @Named("alternateBrandIdType")
        public let alternateBrandIdType: Amazon.Ads.Sponsored.Brands.BrandAlternateId.AlternateBrandIdType

        public init(alternateBrandId: String) {
            self.alternateBrandId = alternateBrandId
            self.alternateBrandIdType = .brandRegistry
        }

        private init(alternateBrandId: String, alternateBrandIdType: Amazon.Ads.Sponsored.Brands.BrandAlternateId.AlternateBrandIdType) {
            self.alternateBrandId = alternateBrandId
            self.alternateBrandIdType = alternateBrandIdType
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.BrandAlternateId.AlternateBrandIdType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.BrandAlternateId {
    public enum AlternateBrandIdType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case brandRegistry = "BRAND_REGISTRY"
    }
}

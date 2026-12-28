public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentCreative: Hashable, Sendable, JSON.Coded {
        @Named("assetBasedCreativeSettings")
        public var assetBasedCreativeSettings: Amazon.Ads.DSP.AssetBasedCreativeSettings?
        @Named("brandStoreSettings")
        public var brandStoreSettings: Amazon.Ads.DSP.BrandStoreSettings?
        @Named("responsiveEcommerceSettings")
        public var responsiveEcommerceSettings: Amazon.Ads.DSP.ResponsiveEcommerceSettings?

        @inline(never)
        public init(
            assetBasedCreativeSettings: Amazon.Ads.DSP.AssetBasedCreativeSettings? = nil,
            brandStoreSettings: Amazon.Ads.DSP.BrandStoreSettings? = nil,
            responsiveEcommerceSettings: Amazon.Ads.DSP.ResponsiveEcommerceSettings? = nil
        ) {
            self.assetBasedCreativeSettings = assetBasedCreativeSettings
            self.brandStoreSettings = brandStoreSettings
            self.responsiveEcommerceSettings = responsiveEcommerceSettings
        }
    }
}

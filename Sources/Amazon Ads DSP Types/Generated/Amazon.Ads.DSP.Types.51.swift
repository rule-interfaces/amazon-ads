public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateComponentCreative: Hashable, Sendable, JSON.Coded {
        @Named("assetBasedCreativeSettings")
        public var assetBasedCreativeSettings: Amazon.Ads.DSP.UpdateAssetBasedCreativeSettings?
        @Named("brandStoreSettings")
        public var brandStoreSettings: Amazon.Ads.DSP.UpdateBrandStoreSettings?
        @Named("responsiveEcommerceSettings")
        public var responsiveEcommerceSettings: Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings?

        @inline(never)
        public init(
            assetBasedCreativeSettings: Amazon.Ads.DSP.UpdateAssetBasedCreativeSettings? = nil,
            brandStoreSettings: Amazon.Ads.DSP.UpdateBrandStoreSettings? = nil,
            responsiveEcommerceSettings: Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings? = nil
        ) {
            self.assetBasedCreativeSettings = assetBasedCreativeSettings
            self.brandStoreSettings = brandStoreSettings
            self.responsiveEcommerceSettings = responsiveEcommerceSettings
        }
    }
}

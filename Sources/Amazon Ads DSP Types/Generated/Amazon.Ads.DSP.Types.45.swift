public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateComponentCreative: Hashable, Sendable, JSON.Coded {
        @Named("assetBasedCreativeSettings")
        public var assetBasedCreativeSettings: Amazon.Ads.DSP.CreateAssetBasedCreativeSettings?
        @Named("brandStoreSettings")
        public var brandStoreSettings: Amazon.Ads.DSP.CreateBrandStoreSettings?
        @Named("responsiveEcommerceSettings")
        public var responsiveEcommerceSettings: Amazon.Ads.DSP.CreateResponsiveEcommerceSettings?

        @inline(never)
        public init(
            assetBasedCreativeSettings: Amazon.Ads.DSP.CreateAssetBasedCreativeSettings? = nil,
            brandStoreSettings: Amazon.Ads.DSP.CreateBrandStoreSettings? = nil,
            responsiveEcommerceSettings: Amazon.Ads.DSP.CreateResponsiveEcommerceSettings? = nil
        ) {
            self.assetBasedCreativeSettings = assetBasedCreativeSettings
            self.brandStoreSettings = brandStoreSettings
            self.responsiveEcommerceSettings = responsiveEcommerceSettings
        }
    }
}

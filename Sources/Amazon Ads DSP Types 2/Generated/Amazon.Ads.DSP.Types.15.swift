public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThirdPartyCreative: Hashable, Sendable, JSON.Coded {
        @Named("thirdPartyDisplaySettings")
        public var thirdPartyDisplaySettings: Amazon.Ads.DSP.CreateThirdPartyDisplaySettings?
        @Named("thirdPartyVideoSettings")
        public var thirdPartyVideoSettings: Amazon.Ads.DSP.CreateThirdPartyVideoSettings?

        public init(thirdPartyDisplaySettings: Amazon.Ads.DSP.CreateThirdPartyDisplaySettings? = nil, thirdPartyVideoSettings: Amazon.Ads.DSP.CreateThirdPartyVideoSettings? = nil) {
            self.thirdPartyDisplaySettings = thirdPartyDisplaySettings
            self.thirdPartyVideoSettings = thirdPartyVideoSettings
        }
    }
}

public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateThirdPartyCreative: Hashable, Sendable, JSON.Coded {
        @Named("thirdPartyDisplaySettings")
        public var thirdPartyDisplaySettings: Amazon.Ads.DSP.UpdateThirdPartyDisplaySettings?
        @Named("thirdPartyVideoSettings")
        public var thirdPartyVideoSettings: Amazon.Ads.DSP.UpdateThirdPartyVideoSettings?

        public init(thirdPartyDisplaySettings: Amazon.Ads.DSP.UpdateThirdPartyDisplaySettings? = nil, thirdPartyVideoSettings: Amazon.Ads.DSP.UpdateThirdPartyVideoSettings? = nil) {
            self.thirdPartyDisplaySettings = thirdPartyDisplaySettings
            self.thirdPartyVideoSettings = thirdPartyVideoSettings
        }
    }
}

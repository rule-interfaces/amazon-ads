public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyCreative: Hashable, Sendable, JSON.Coded {
        @Named("thirdPartyDisplaySettings")
        public var thirdPartyDisplaySettings: Amazon.Ads.DSP.ThirdPartyDisplaySettings?
        @Named("thirdPartyVideoSettings")
        public var thirdPartyVideoSettings: Amazon.Ads.DSP.ThirdPartyVideoSettings?

        public init(thirdPartyDisplaySettings: Amazon.Ads.DSP.ThirdPartyDisplaySettings? = nil, thirdPartyVideoSettings: Amazon.Ads.DSP.ThirdPartyVideoSettings? = nil) {
            self.thirdPartyDisplaySettings = thirdPartyDisplaySettings
            self.thirdPartyVideoSettings = thirdPartyVideoSettings
        }
    }
}

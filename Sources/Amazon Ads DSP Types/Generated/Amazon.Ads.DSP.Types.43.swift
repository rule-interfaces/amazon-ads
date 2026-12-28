public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDisplayCreative: Hashable, Sendable, JSON.Coded {
        @Named("standardDisplaySettings")
        public var standardDisplaySettings: Amazon.Ads.DSP.CreateStandardDisplaySettings?

        public init(standardDisplaySettings: Amazon.Ads.DSP.CreateStandardDisplaySettings? = nil) {
            self.standardDisplaySettings = standardDisplaySettings
        }
    }
}

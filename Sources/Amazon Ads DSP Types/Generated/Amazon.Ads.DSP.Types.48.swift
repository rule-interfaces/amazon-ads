public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDisplayCreative: Hashable, Sendable, JSON.Coded {
        @Named("standardDisplaySettings")
        public var standardDisplaySettings: Amazon.Ads.DSP.UpdateStandardDisplaySettings?

        public init(standardDisplaySettings: Amazon.Ads.DSP.UpdateStandardDisplaySettings? = nil) {
            self.standardDisplaySettings = standardDisplaySettings
        }
    }
}

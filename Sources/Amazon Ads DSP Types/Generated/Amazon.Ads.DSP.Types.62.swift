public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisplayCreative: Hashable, Sendable, JSON.Coded {
        @Named("standardDisplaySettings")
        public var standardDisplaySettings: Amazon.Ads.DSP.StandardDisplaySettings?

        public init(standardDisplaySettings: Amazon.Ads.DSP.StandardDisplaySettings? = nil) {
            self.standardDisplaySettings = standardDisplaySettings
        }
    }
}

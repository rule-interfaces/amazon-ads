public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        @Named("adGroup")
        public var adGroup: Amazon.Ads.DSP.AdGroup
        public var index: Int32

        public init(adGroup: Amazon.Ads.DSP.AdGroup, index: Int32) {
            self.adGroup = adGroup
            self.index = index
        }
    }
}

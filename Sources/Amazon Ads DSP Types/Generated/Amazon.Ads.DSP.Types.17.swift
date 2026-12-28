public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationIndexUpdate: Hashable, Sendable, JSON.Coded {
        @Named("indexId")
        public var indexId: String
        @Named("indexData")
        public var indexData: Amazon.Ads.DSP.UpdateIndexValues?

        public init(indexId: String, indexData: Amazon.Ads.DSP.UpdateIndexValues? = nil) {
            self.indexId = indexId
            self.indexData = indexData
        }
    }
}

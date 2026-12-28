public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoCreative: Hashable, Sendable, JSON.Coded {
        @Named("onlineVideoSettings")
        public var onlineVideoSettings: Amazon.Ads.DSP.OnlineVideoSettings?
        @Named("streamingTvSettings")
        public var streamingTvSettings: Amazon.Ads.DSP.StreamingTvSettings?

        public init(onlineVideoSettings: Amazon.Ads.DSP.OnlineVideoSettings? = nil, streamingTvSettings: Amazon.Ads.DSP.StreamingTvSettings? = nil) {
            self.onlineVideoSettings = onlineVideoSettings
            self.streamingTvSettings = streamingTvSettings
        }
    }
}

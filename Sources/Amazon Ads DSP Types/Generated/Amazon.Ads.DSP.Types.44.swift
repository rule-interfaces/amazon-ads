public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVideoCreative: Hashable, Sendable, JSON.Coded {
        @Named("onlineVideoSettings")
        public var onlineVideoSettings: Amazon.Ads.DSP.CreateOnlineVideoSettings?
        @Named("streamingTvSettings")
        public var streamingTvSettings: Amazon.Ads.DSP.CreateStreamingTvSettings?

        public init(onlineVideoSettings: Amazon.Ads.DSP.CreateOnlineVideoSettings? = nil, streamingTvSettings: Amazon.Ads.DSP.CreateStreamingTvSettings? = nil) {
            self.onlineVideoSettings = onlineVideoSettings
            self.streamingTvSettings = streamingTvSettings
        }
    }
}

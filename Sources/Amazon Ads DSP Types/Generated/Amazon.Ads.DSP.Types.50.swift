public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateVideoCreative: Hashable, Sendable, JSON.Coded {
        @Named("onlineVideoSettings")
        public var onlineVideoSettings: Amazon.Ads.DSP.UpdateOnlineVideoSettings?
        @Named("streamingTvSettings")
        public var streamingTvSettings: Amazon.Ads.DSP.UpdateStreamingTvSettings?

        public init(onlineVideoSettings: Amazon.Ads.DSP.UpdateOnlineVideoSettings? = nil, streamingTvSettings: Amazon.Ads.DSP.UpdateStreamingTvSettings? = nil) {
            self.onlineVideoSettings = onlineVideoSettings
            self.streamingTvSettings = streamingTvSettings
        }
    }
}

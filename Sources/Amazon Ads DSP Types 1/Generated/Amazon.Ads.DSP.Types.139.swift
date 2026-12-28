public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickToUrlAudioCallToActionSettings: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

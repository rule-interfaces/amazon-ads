import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSpotlightVideoSettings: Hashable, Sendable, JSON.Coded {
        @Named("optimizeText")
        public var optimizeText: Bool?
        public var videos: [Amazon.Ads.Sponsored.Products.CreateVideo]?

        public init(optimizeText: Bool? = nil, videos: [Amazon.Ads.Sponsored.Products.CreateVideo]? = nil) {
            self.optimizeText = optimizeText
            self.videos = videos
        }
    }
}

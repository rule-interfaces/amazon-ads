import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSpotlightVideoSettings: Hashable, Sendable, JSON.Coded {
        @Named("optimizeText")
        public var optimizeText: Bool
        public var videos: [Amazon.Ads.Sponsored.Products.CreateVideo]

        public init(optimizeText: Bool, videos: [Amazon.Ads.Sponsored.Products.CreateVideo]) {
            self.optimizeText = optimizeText
            self.videos = videos
        }
    }
}

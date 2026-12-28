import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStoreSpotlightLandingPage: Hashable, Sendable, JSON.Coded {
        @Named("landingPageType")
        public var landingPageType: String?
        @Named("landingPageUrl")
        public var landingPageUrl: String?

        public init(landingPageType: String? = nil, landingPageUrl: String? = nil) {
            self.landingPageType = landingPageType
            self.landingPageUrl = landingPageUrl
        }
    }
}

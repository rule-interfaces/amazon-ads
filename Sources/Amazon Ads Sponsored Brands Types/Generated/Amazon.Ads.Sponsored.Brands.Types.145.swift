import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateStoreSpotlightLandingPage: Hashable, Sendable, JSON.Coded {
        @Named("landingPageType")
        public let landingPageType: Amazon.Ads.Sponsored.Brands.CreateStoreSpotlightLandingPage.LandingPageType
        @Named("landingPageUrl")
        public var landingPageUrl: String

        public init(landingPageUrl: String) {
            self.landingPageUrl = landingPageUrl
            self.landingPageType = .store
        }

        private init(landingPageType: Amazon.Ads.Sponsored.Brands.CreateStoreSpotlightLandingPage.LandingPageType, landingPageUrl: String) {
            self.landingPageType = landingPageType
            self.landingPageUrl = landingPageUrl
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateStoreSpotlightLandingPage.LandingPageType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.CreateStoreSpotlightLandingPage {
    public enum LandingPageType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case store = "STORE"
    }
}

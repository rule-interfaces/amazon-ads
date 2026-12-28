import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateVideoLandingPage: Hashable, Sendable, JSON.Coded {
        @Named("landingPageType")
        public var landingPageType: Amazon.Ads.Sponsored.Brands.UpdateVideoLandingPage.LandingPageType?
        @Named("landingPageUrl")
        public var landingPageUrl: String?

        public init(landingPageType: Amazon.Ads.Sponsored.Brands.UpdateVideoLandingPage.LandingPageType? = nil, landingPageUrl: String? = nil) {
            self.landingPageType = landingPageType
            self.landingPageUrl = landingPageUrl
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.UpdateVideoLandingPage.LandingPageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DETAIL_PAGE": .detailPage
            case "STORE": .store
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .detailPage: "DETAIL_PAGE"
        case .store: "STORE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.UpdateVideoLandingPage {
    public enum LandingPageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case detailPage
        case store
        case other(String)
    }
}

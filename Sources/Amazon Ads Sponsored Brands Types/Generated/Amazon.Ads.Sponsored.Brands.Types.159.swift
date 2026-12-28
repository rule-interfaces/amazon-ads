import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCollectionLandingPage: Hashable, Sendable, JSON.Coded {
        @Named("landingPageType")
        public var landingPageType: Amazon.Ads.Sponsored.Brands.UpdateCollectionLandingPage.LandingPageType?
        @Named("landingPageUrl")
        public var landingPageUrl: String?

        public init(landingPageType: Amazon.Ads.Sponsored.Brands.UpdateCollectionLandingPage.LandingPageType? = nil, landingPageUrl: String? = nil) {
            self.landingPageType = landingPageType
            self.landingPageUrl = landingPageUrl
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.UpdateCollectionLandingPage.LandingPageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASIN_LIST": .asinList
            case "STORE": .store
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asinList: "ASIN_LIST"
        case .store: "STORE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.UpdateCollectionLandingPage {
    public enum LandingPageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asinList
        case store
        case other(String)
    }
}

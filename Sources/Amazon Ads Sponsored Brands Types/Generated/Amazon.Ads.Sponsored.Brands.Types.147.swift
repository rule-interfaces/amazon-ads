import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductCollectionLandingPage: Hashable, Sendable, JSON.Coded {
        @Named("landingPageType")
        public var landingPageType: Amazon.Ads.Sponsored.Brands.CreateProductCollectionLandingPage.LandingPageType
        @Named("landingPageAsins")
        public var landingPageAsins: Amazon.Ads.Sponsored.Brands.CreateLandingPageAsins?
        @Named("landingPageUrl")
        public var landingPageUrl: String?

        public init(
            landingPageType: Amazon.Ads.Sponsored.Brands.CreateProductCollectionLandingPage.LandingPageType,
            landingPageAsins: Amazon.Ads.Sponsored.Brands.CreateLandingPageAsins? = nil,
            landingPageUrl: String? = nil
        ) {
            self.landingPageType = landingPageType
            self.landingPageAsins = landingPageAsins
            self.landingPageUrl = landingPageUrl
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateProductCollectionLandingPage.LandingPageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASIN_LIST": .asinList
            case "CUSTOM_URL": .customUrl
            case "STORE": .store
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asinList: "ASIN_LIST"
        case .customUrl: "CUSTOM_URL"
        case .store: "STORE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateProductCollectionLandingPage {
    public enum LandingPageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asinList
        case customUrl
        case store
        case other(String)
    }
}

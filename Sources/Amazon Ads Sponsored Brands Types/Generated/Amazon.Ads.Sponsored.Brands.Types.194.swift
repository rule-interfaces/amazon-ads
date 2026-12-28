public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePlacementBidAdjustment: Hashable, Sendable, JSON.Coded {
        public var percentage: Int32
        public var placement: Amazon.Ads.Sponsored.Brands.CreatePlacementBidAdjustment.Placement

        public init(percentage: Int32, placement: Amazon.Ads.Sponsored.Brands.CreatePlacementBidAdjustment.Placement) {
            self.percentage = percentage
            self.placement = placement
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreatePlacementBidAdjustment.Placement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HOME_PAGE": .homePage
            case "PRODUCT_PAGE": .productPage
            case "REST_OF_SEARCH": .restOfSearch
            case "TOP_OF_SEARCH": .topOfSearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .homePage: "HOME_PAGE"
        case .productPage: "PRODUCT_PAGE"
        case .restOfSearch: "REST_OF_SEARCH"
        case .topOfSearch: "TOP_OF_SEARCH"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreatePlacementBidAdjustment {
    public enum Placement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case homePage
        case productPage
        case restOfSearch
        case topOfSearch
        case other(String)
    }
}

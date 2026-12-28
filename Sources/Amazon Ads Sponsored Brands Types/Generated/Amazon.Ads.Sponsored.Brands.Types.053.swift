import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetCreate: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Brands.TargetCreate.AdProduct
        public var negative: Bool
        public var state: Amazon.Ads.Sponsored.Brands.TargetCreate.State
        @Named("targetDetails")
        public var targetDetails: Amazon.Ads.Sponsored.Brands.CreateTargetDetails
        @Named("targetType")
        public var targetType: Amazon.Ads.Sponsored.Brands.TargetCreate.TargetType
        public var bid: Amazon.Ads.Sponsored.Brands.CreateTargetBid?
        @Named("campaignId")
        public var campaignId: String?

        public init(
            adGroupId: String,
            negative: Bool,
            state: Amazon.Ads.Sponsored.Brands.TargetCreate.State,
            targetDetails: Amazon.Ads.Sponsored.Brands.CreateTargetDetails,
            targetType: Amazon.Ads.Sponsored.Brands.TargetCreate.TargetType,
            bid: Amazon.Ads.Sponsored.Brands.CreateTargetBid? = nil,
            campaignId: String? = nil
        ) {
            self.adGroupId = adGroupId
            self.negative = negative
            self.state = state
            self.targetDetails = targetDetails
            self.targetType = targetType
            self.bid = bid
            self.campaignId = campaignId
            self.adProduct = .sponsoredBrands
        }

        private init(
            adGroupId: String,
            adProduct: Amazon.Ads.Sponsored.Brands.TargetCreate.AdProduct,
            negative: Bool,
            state: Amazon.Ads.Sponsored.Brands.TargetCreate.State,
            targetDetails: Amazon.Ads.Sponsored.Brands.CreateTargetDetails,
            targetType: Amazon.Ads.Sponsored.Brands.TargetCreate.TargetType,
            bid: Amazon.Ads.Sponsored.Brands.CreateTargetBid?,
            campaignId: String?
        ) {
            self.adGroupId = adGroupId
            self.adProduct = adProduct
            self.negative = negative
            self.state = state
            self.targetDetails = targetDetails
            self.targetType = targetType
            self.bid = bid
            self.campaignId = campaignId
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.TargetCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.TargetCreate.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.TargetCreate.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEYWORD": .keyword
            case "PRODUCT": .product
            case "PRODUCT_CATEGORY": .productCategory
            case "THEME": .theme
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keyword: "KEYWORD"
        case .product: "PRODUCT"
        case .productCategory: "PRODUCT_CATEGORY"
        case .theme: "THEME"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.TargetCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredBrands = "SPONSORED_BRANDS"
    }
}

extension Amazon.Ads.Sponsored.Brands.TargetCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Brands.TargetCreate {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyword
        case product
        case productCategory
        case theme
        case other(String)
    }
}

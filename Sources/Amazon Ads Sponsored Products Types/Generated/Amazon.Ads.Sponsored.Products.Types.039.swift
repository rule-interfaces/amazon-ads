import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetCreate: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Products.TargetCreate.AdProduct
        public var negative: Bool
        public var state: Amazon.Ads.Sponsored.Products.TargetCreate.State
        @Named("targetDetails")
        public var targetDetails: Amazon.Ads.Sponsored.Products.CreateTargetDetails
        @Named("targetType")
        public var targetType: Amazon.Ads.Sponsored.Products.TargetCreate.TargetType
        @Named("adGroupId")
        public var adGroupId: String?
        public var bid: Amazon.Ads.Sponsored.Products.CreateTargetBid?
        @Named("campaignId")
        public var campaignId: String?
        public var tags: [Amazon.Ads.Sponsored.Products.CreateTag]?

        public init(
            negative: Bool,
            state: Amazon.Ads.Sponsored.Products.TargetCreate.State,
            targetDetails: Amazon.Ads.Sponsored.Products.CreateTargetDetails,
            targetType: Amazon.Ads.Sponsored.Products.TargetCreate.TargetType,
            adGroupId: String? = nil,
            bid: Amazon.Ads.Sponsored.Products.CreateTargetBid? = nil,
            campaignId: String? = nil,
            tags: [Amazon.Ads.Sponsored.Products.CreateTag]? = nil
        ) {
            self.negative = negative
            self.state = state
            self.targetDetails = targetDetails
            self.targetType = targetType
            self.adGroupId = adGroupId
            self.bid = bid
            self.campaignId = campaignId
            self.tags = tags
            self.adProduct = .sponsoredProducts
        }

        private init(
            adProduct: Amazon.Ads.Sponsored.Products.TargetCreate.AdProduct,
            negative: Bool,
            state: Amazon.Ads.Sponsored.Products.TargetCreate.State,
            targetDetails: Amazon.Ads.Sponsored.Products.CreateTargetDetails,
            targetType: Amazon.Ads.Sponsored.Products.TargetCreate.TargetType,
            adGroupId: String?,
            bid: Amazon.Ads.Sponsored.Products.CreateTargetBid?,
            campaignId: String?,
            tags: [Amazon.Ads.Sponsored.Products.CreateTag]?
        ) {
            self.adProduct = adProduct
            self.negative = negative
            self.state = state
            self.targetDetails = targetDetails
            self.targetType = targetType
            self.adGroupId = adGroupId
            self.bid = bid
            self.campaignId = campaignId
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.TargetCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Products.TargetCreate.State {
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

extension Amazon.Ads.Sponsored.Products.TargetCreate.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEYWORD": .keyword
            case "LOCATION": .location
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
        case .location: "LOCATION"
        case .product: "PRODUCT"
        case .productCategory: "PRODUCT_CATEGORY"
        case .theme: "THEME"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.TargetCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredProducts = "SPONSORED_PRODUCTS"
    }
}

extension Amazon.Ads.Sponsored.Products.TargetCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.TargetCreate {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyword
        case location
        case product
        case productCategory
        case theme
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdCreate: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("adProduct")
        public let adProduct: Amazon.Ads.Sponsored.Brands.AdCreate.AdProduct
        @Named("adType")
        public let adType: Amazon.Ads.Sponsored.Brands.AdCreate.AdType
        public var creative: Amazon.Ads.Sponsored.Brands.AdCreate.Creative
        public var name: String
        public var state: Amazon.Ads.Sponsored.Brands.AdCreate.State
        public var tags: [Amazon.Ads.Sponsored.Brands.CreateTag]?

        @inline(never)
        public init(
            adGroupId: String,
            creative: Amazon.Ads.Sponsored.Brands.AdCreate.Creative,
            name: String,
            state: Amazon.Ads.Sponsored.Brands.AdCreate.State,
            tags: [Amazon.Ads.Sponsored.Brands.CreateTag]? = nil
        ) {
            self.adGroupId = adGroupId
            self.creative = creative
            self.name = name
            self.state = state
            self.tags = tags
            self.adProduct = .sponsoredBrands
            self.adType = .component
        }

        private init(
            adGroupId: String,
            adProduct: Amazon.Ads.Sponsored.Brands.AdCreate.AdProduct,
            adType: Amazon.Ads.Sponsored.Brands.AdCreate.AdType,
            creative: Amazon.Ads.Sponsored.Brands.AdCreate.Creative,
            name: String,
            state: Amazon.Ads.Sponsored.Brands.AdCreate.State,
            tags: [Amazon.Ads.Sponsored.Brands.CreateTag]?
        ) {
            self.adGroupId = adGroupId
            self.adProduct = adProduct
            self.adType = adType
            self.creative = creative
            self.name = name
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.AdCreate.AdType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.AdCreate.State {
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

extension Amazon.Ads.Sponsored.Brands.AdCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sponsoredBrands = "SPONSORED_BRANDS"
    }
}

extension Amazon.Ads.Sponsored.Brands.AdCreate {
    public enum AdType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case component = "COMPONENT"
    }
}

extension Amazon.Ads.Sponsored.Brands.AdCreate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creative: Hashable, Sendable, JSON.Coded {
        @Named("componentCreative")
        public var componentCreative: Amazon.Ads.Sponsored.Brands.CreateComponentCreative

        @inline(never)
        public init(componentCreative: Amazon.Ads.Sponsored.Brands.CreateComponentCreative) {
            self.componentCreative = componentCreative
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

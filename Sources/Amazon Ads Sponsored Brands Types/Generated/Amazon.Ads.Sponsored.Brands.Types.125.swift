import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBidSettings: Hashable, Sendable, JSON.Coded {
        @Named("bidAdjustments")
        public var bidAdjustments: Amazon.Ads.Sponsored.Brands.CreateBidAdjustments?
        @Named("bidStrategy")
        public var bidStrategy: Amazon.Ads.Sponsored.Brands.CreateBidSettings.BidStrategy?

        public init(bidAdjustments: Amazon.Ads.Sponsored.Brands.CreateBidAdjustments? = nil, bidStrategy: Amazon.Ads.Sponsored.Brands.CreateBidSettings.BidStrategy? = nil) {
            self.bidAdjustments = bidAdjustments
            self.bidStrategy = bidStrategy
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateBidSettings.BidStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANUAL": .manual
            case "SALES_UP_AND_DOWN": .salesUpAndDown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "MANUAL"
        case .salesUpAndDown: "SALES_UP_AND_DOWN"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreateBidSettings {
    public enum BidStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case salesUpAndDown
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBidSettings: Hashable, Sendable, JSON.Coded {
        @Named("bidAdjustments")
        public var bidAdjustments: Amazon.Ads.Sponsored.Products.CreateBidAdjustments?
        @Named("bidStrategy")
        public var bidStrategy: Amazon.Ads.Sponsored.Products.CreateBidSettings.BidStrategy?

        public init(bidAdjustments: Amazon.Ads.Sponsored.Products.CreateBidAdjustments? = nil, bidStrategy: Amazon.Ads.Sponsored.Products.CreateBidSettings.BidStrategy? = nil) {
            self.bidAdjustments = bidAdjustments
            self.bidStrategy = bidStrategy
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateBidSettings.BidStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANUAL": .manual
            case "RULE_BASED": .ruleBased
            case "SALES_DOWN_ONLY": .salesDownOnly
            case "SALES_UP_AND_DOWN": .salesUpAndDown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "MANUAL"
        case .ruleBased: "RULE_BASED"
        case .salesDownOnly: "SALES_DOWN_ONLY"
        case .salesUpAndDown: "SALES_UP_AND_DOWN"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateBidSettings {
    public enum BidStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case ruleBased
        case salesDownOnly
        case salesUpAndDown
        case other(String)
    }
}

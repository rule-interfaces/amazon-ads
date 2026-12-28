import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBidSettings: Hashable, Sendable, JSON.Coded {
        @Named("bidAdjustments")
        public var bidAdjustments: Amazon.Ads.Sponsored.Products.Global.UpdateBidAdjustments?
        @Named("bidStrategy")
        public var bidStrategy: Amazon.Ads.Sponsored.Products.Global.UpdateBidSettings.BidStrategy?

        public init(bidAdjustments: Amazon.Ads.Sponsored.Products.Global.UpdateBidAdjustments? = nil, bidStrategy: Amazon.Ads.Sponsored.Products.Global.UpdateBidSettings.BidStrategy? = nil) {
            self.bidAdjustments = bidAdjustments
            self.bidStrategy = bidStrategy
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.UpdateBidSettings.BidStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANUAL": .manual
            case "NEW_TO_BRAND": .newToBrand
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
        case .newToBrand: "NEW_TO_BRAND"
        case .ruleBased: "RULE_BASED"
        case .salesDownOnly: "SALES_DOWN_ONLY"
        case .salesUpAndDown: "SALES_UP_AND_DOWN"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.UpdateBidSettings {
    public enum BidStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case newToBrand
        case ruleBased
        case salesDownOnly
        case salesUpAndDown
        case other(String)
    }
}

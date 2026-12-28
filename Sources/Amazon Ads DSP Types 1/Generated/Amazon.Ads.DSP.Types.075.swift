import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateInventorySourceTarget: Hashable, Sendable, JSON.Coded {
        @Named("inventorySourceId")
        public var inventorySourceId: Amazon.Ads.DSP.CreateMarketplaceStringValue
        @Named("inventorySourceType")
        public var inventorySourceType: Amazon.Ads.DSP.CreateInventorySourceTarget.InventorySourceType

        public init(inventorySourceId: Amazon.Ads.DSP.CreateMarketplaceStringValue, inventorySourceType: Amazon.Ads.DSP.CreateInventorySourceTarget.InventorySourceType) {
            self.inventorySourceId = inventorySourceId
            self.inventorySourceType = inventorySourceType
        }
    }
}

extension Amazon.Ads.DSP.CreateInventorySourceTarget.InventorySourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON": .amazon
            case "APD": .apd
            case "DEAL": .deal
            case "INVENTORY_GROUP": .inventoryGroup
            case "THIRD_PARTY_EXCHANGE": .thirdPartyExchange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazon: "AMAZON"
        case .apd: "APD"
        case .deal: "DEAL"
        case .inventoryGroup: "INVENTORY_GROUP"
        case .thirdPartyExchange: "THIRD_PARTY_EXCHANGE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateInventorySourceTarget {
    public enum InventorySourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case apd
        case deal
        case inventoryGroup
        case thirdPartyExchange
        case other(String)
    }
}

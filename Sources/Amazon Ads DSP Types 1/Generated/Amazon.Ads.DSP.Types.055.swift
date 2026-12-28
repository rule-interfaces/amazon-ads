import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TacticKey: Hashable, Sendable, JSON.Coded {
        @Named("primaryInventoryType")
        public var primaryInventoryType: Amazon.Ads.DSP.TacticKey.PrimaryInventoryType
        @Named("tacticType")
        public var tacticType: Amazon.Ads.DSP.TacticKey.TacticType

        public init(primaryInventoryType: Amazon.Ads.DSP.TacticKey.PrimaryInventoryType, tacticType: Amazon.Ads.DSP.TacticKey.TacticType) {
            self.primaryInventoryType = primaryInventoryType
            self.tacticType = tacticType
        }
    }
}

extension Amazon.Ads.DSP.TacticKey.PrimaryInventoryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUDIO": .audio
            case "DISPLAY": .display
            case "VIDEO_OLV": .videoOlv
            case "VIDEO_STV": .videoStv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audio: "AUDIO"
        case .display: "DISPLAY"
        case .videoOlv: "VIDEO_OLV"
        case .videoStv: "VIDEO_STV"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.TacticKey.TacticType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWARENESS": .awareness
            case "CUSTOMER_ACQUISITION": .customerAcquisition
            case "MAXIMIZE_PERFORMANCE": .maximizePerformance
            case "PROSPECTING": .prospecting
            case "REMARKETING": .remarketing
            case "RETENTION": .retention
            case "SEARCH": .search
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awareness: "AWARENESS"
        case .customerAcquisition: "CUSTOMER_ACQUISITION"
        case .maximizePerformance: "MAXIMIZE_PERFORMANCE"
        case .prospecting: "PROSPECTING"
        case .remarketing: "REMARKETING"
        case .retention: "RETENTION"
        case .search: "SEARCH"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.TacticKey {
    public enum PrimaryInventoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audio
        case display
        case videoOlv
        case videoStv
        case other(String)
    }
}

extension Amazon.Ads.DSP.TacticKey {
    public enum TacticType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awareness
        case customerAcquisition
        case maximizePerformance
        case prospecting
        case remarketing
        case retention
        case search
        case other(String)
    }
}

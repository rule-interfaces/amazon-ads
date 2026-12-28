public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDVBrandSafetyContentCategoriesWithRiskMap: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: Amazon.Ads.DSP.CreateDVBrandSafetyContentCategoriesWithRiskMap.Value

        public init(key: String, value: Amazon.Ads.DSP.CreateDVBrandSafetyContentCategoriesWithRiskMap.Value) {
            self.key = key
            self.value = value
        }
    }
}

extension Amazon.Ads.DSP.CreateDVBrandSafetyContentCategoriesWithRiskMap.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "HIGH": .high
            case "HIGH_MEDIUM": .highMedium
            case "HIGH_MEDIUM_LOW": .highMediumLow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .high: "HIGH"
        case .highMedium: "HIGH_MEDIUM"
        case .highMediumLow: "HIGH_MEDIUM_LOW"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateDVBrandSafetyContentCategoriesWithRiskMap {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case high
        case highMedium
        case highMediumLow
        case other(String)
    }
}

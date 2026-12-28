import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IneligibleAutomatedTargetingTacticReason: Hashable, Sendable, JSON.Coded {
        @Named("reasonCode")
        public var reasonCode: Amazon.Ads.DSP.IneligibleAutomatedTargetingTacticReason.ReasonCode
        @Named("reasonMessage")
        public var reasonMessage: String

        public init(reasonCode: Amazon.Ads.DSP.IneligibleAutomatedTargetingTacticReason.ReasonCode, reasonMessage: String) {
            self.reasonCode = reasonCode
            self.reasonMessage = reasonMessage
        }
    }
}

extension Amazon.Ads.DSP.IneligibleAutomatedTargetingTacticReason.ReasonCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONVERSION_SELECTIONS_EMPTY": .conversionSelectionsEmpty
            case "CONVERSION_SELECTIONS_EXCEEDED": .conversionSelectionsExceeded
            case "CONVERSION_SELECTIONS_MINIMUM_NOT_MET": .conversionSelectionsMinimumNotMet
            case "NOT_ELIGIBLE_ADVERTISER": .notEligibleAdvertiser
            case "NOT_ELIGIBLE_GOAL": .notEligibleGoal
            case "NOT_ELIGIBLE_INVENTORY_TYPE": .notEligibleInventoryType
            case "UNSUPPORTED_COUNTRY": .unsupportedCountry
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversionSelectionsEmpty: "CONVERSION_SELECTIONS_EMPTY"
        case .conversionSelectionsExceeded: "CONVERSION_SELECTIONS_EXCEEDED"
        case .conversionSelectionsMinimumNotMet: "CONVERSION_SELECTIONS_MINIMUM_NOT_MET"
        case .notEligibleAdvertiser: "NOT_ELIGIBLE_ADVERTISER"
        case .notEligibleGoal: "NOT_ELIGIBLE_GOAL"
        case .notEligibleInventoryType: "NOT_ELIGIBLE_INVENTORY_TYPE"
        case .unsupportedCountry: "UNSUPPORTED_COUNTRY"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.IneligibleAutomatedTargetingTacticReason {
    public enum ReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversionSelectionsEmpty
        case conversionSelectionsExceeded
        case conversionSelectionsMinimumNotMet
        case notEligibleAdvertiser
        case notEligibleGoal
        case notEligibleInventoryType
        case unsupportedCountry
        case other(String)
    }
}

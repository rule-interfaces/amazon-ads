public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentSpendCalculationModeFilter: Hashable, Sendable, JSON.Coded {
        public var include: [Amazon.Ads.DSP.CommitmentSpendCalculationModeFilter.Include]

        public init(include: [Amazon.Ads.DSP.CommitmentSpendCalculationModeFilter.Include]) {
            self.include = include
        }
    }
}

extension Amazon.Ads.DSP.CommitmentSpendCalculationModeFilter.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADVERTISER_ACCOUNT": .advertiserAccount
            case "CAMPAIGN": .campaign
            case "MANAGER_ACCOUNT": .managerAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .advertiserAccount: "ADVERTISER_ACCOUNT"
        case .campaign: "CAMPAIGN"
        case .managerAccount: "MANAGER_ACCOUNT"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CommitmentSpendCalculationModeFilter {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advertiserAccount
        case campaign
        case managerAccount
        case other(String)
    }
}

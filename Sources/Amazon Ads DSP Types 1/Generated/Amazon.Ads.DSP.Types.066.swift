import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAudienceTarget: Hashable, Sendable, JSON.Coded {
        @Named("audienceId")
        public var audienceId: Amazon.Ads.DSP.CreateMarketplaceStringValue
        @Named("acrossGroupOperator")
        public var acrossGroupOperator: Amazon.Ads.DSP.CreateAudienceTarget.AcrossGroupOperator?
        @Named("groupId")
        public var groupId: String?
        @Named("inGroupOperator")
        public var inGroupOperator: Amazon.Ads.DSP.CreateAudienceTarget.InGroupOperator?

        public init(
            audienceId: Amazon.Ads.DSP.CreateMarketplaceStringValue,
            acrossGroupOperator: Amazon.Ads.DSP.CreateAudienceTarget.AcrossGroupOperator? = nil,
            groupId: String? = nil,
            inGroupOperator: Amazon.Ads.DSP.CreateAudienceTarget.InGroupOperator? = nil
        ) {
            self.audienceId = audienceId
            self.acrossGroupOperator = acrossGroupOperator
            self.groupId = groupId
            self.inGroupOperator = inGroupOperator
        }
    }
}

extension Amazon.Ads.DSP.CreateAudienceTarget.AcrossGroupOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "ANY": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .any: "ANY"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateAudienceTarget.InGroupOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "ANY": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .any: "ANY"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateAudienceTarget {
    public enum AcrossGroupOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case any
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateAudienceTarget {
    public enum InGroupOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case any
        case other(String)
    }
}

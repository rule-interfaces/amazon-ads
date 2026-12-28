public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdAssociation: Hashable, Sendable, JSON.Coded {
        @Named("adAssociationId")
        public var adAssociationId: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("adId")
        public var adId: String
        public var state: Amazon.Ads.DSP.AdAssociation.State
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var weight: Int32?

        public init(
            adAssociationId: String,
            adGroupId: String,
            adId: String,
            state: Amazon.Ads.DSP.AdAssociation.State,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            weight: Int32? = nil
        ) {
            self.adAssociationId = adAssociationId
            self.adGroupId = adGroupId
            self.adId = adId
            self.state = state
            self.endDateTime = endDateTime
            self.startDateTime = startDateTime
            self.weight = weight
        }
    }
}

extension Amazon.Ads.DSP.AdAssociation.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARCHIVED": .archived
            case "ENABLED": .enabled
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .archived: "ARCHIVED"
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.AdAssociation {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

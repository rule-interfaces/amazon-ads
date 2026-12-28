import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePacing: Hashable, Sendable, JSON.Coded {
        @Named("deliveryProfile")
        public var deliveryProfile: Amazon.Ads.DSP.UpdatePacing.DeliveryProfile?

        public init(deliveryProfile: Amazon.Ads.DSP.UpdatePacing.DeliveryProfile? = nil) {
            self.deliveryProfile = deliveryProfile
        }
    }
}

extension Amazon.Ads.DSP.UpdatePacing.DeliveryProfile {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASAP": .asap
            case "EVEN": .even
            case "PACE_AHEAD": .paceAhead
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asap: "ASAP"
        case .even: "EVEN"
        case .paceAhead: "PACE_AHEAD"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.UpdatePacing {
    public enum DeliveryProfile: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asap
        case even
        case paceAhead
        case other(String)
    }
}

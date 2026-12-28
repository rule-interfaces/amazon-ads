public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertisingDealUpdate: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDealId")
        public var advertisingDealId: String
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var price: Amazon.Ads.Sponsored.Brands.UpdateAdvertisingDealPrice?
        @Named("replacingDealId")
        public var replacingDealId: String?
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Amazon.Ads.Sponsored.Brands.AdvertisingDealUpdate.State?

        public init(
            advertisingDealId: String,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            price: Amazon.Ads.Sponsored.Brands.UpdateAdvertisingDealPrice? = nil,
            replacingDealId: String? = nil,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Amazon.Ads.Sponsored.Brands.AdvertisingDealUpdate.State? = nil
        ) {
            self.advertisingDealId = advertisingDealId
            self.endDateTime = endDateTime
            self.name = name
            self.price = price
            self.replacingDealId = replacingDealId
            self.startDateTime = startDateTime
            self.state = state
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdvertisingDealUpdate.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "PROPOSED": .proposed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .proposed: "PROPOSED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdvertisingDealUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case proposed
        case other(String)
    }
}

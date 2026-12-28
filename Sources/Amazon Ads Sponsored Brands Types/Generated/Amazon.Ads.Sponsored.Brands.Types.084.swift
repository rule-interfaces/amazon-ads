public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertisingDeal: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDealId")
        public var advertisingDealId: String
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Amazon.Ads.Sponsored.Brands.AdvertisingDealStatus
        public var price: Amazon.Ads.Sponsored.Brands.AdvertisingDealPrice?
        @Named("replacingDealId")
        public var replacingDealId: String?
        public var state: Amazon.Ads.Sponsored.Brands.AdvertisingDeal.State?

        public init(
            advertisingDealId: String,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Amazon.Ads.Sponsored.Brands.AdvertisingDealStatus,
            price: Amazon.Ads.Sponsored.Brands.AdvertisingDealPrice? = nil,
            replacingDealId: String? = nil,
            state: Amazon.Ads.Sponsored.Brands.AdvertisingDeal.State? = nil
        ) {
            self.advertisingDealId = advertisingDealId
            self.endDateTime = endDateTime
            self.name = name
            self.startDateTime = startDateTime
            self.status = status
            self.price = price
            self.replacingDealId = replacingDealId
            self.state = state
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdvertisingDeal.State {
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

extension Amazon.Ads.Sponsored.Brands.AdvertisingDeal {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case proposed
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertisingDealStatus: Hashable, Sendable, JSON.Coded {
        public var status: Amazon.Ads.Sponsored.Brands.AdvertisingDealStatus.Status

        public init(status: Amazon.Ads.Sponsored.Brands.AdvertisingDealStatus.Status) {
            self.status = status
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdvertisingDealStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "MODERATION_APPROVED": .moderationApproved
            case "PROPOSED": .proposed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .moderationApproved: "MODERATION_APPROVED"
        case .proposed: "PROPOSED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdvertisingDealStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case moderationApproved
        case proposed
        case other(String)
    }
}

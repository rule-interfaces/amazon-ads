public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMarketplaceCampaignFieldOverrides: Hashable, Sendable, JSON.Coded {
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var optimizations: Amazon.Ads.Sponsored.Products.Global.CreateCampaignOptimizations?
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceCampaignFieldOverrides.State?
        public var tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]?

        public init(
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            optimizations: Amazon.Ads.Sponsored.Products.Global.CreateCampaignOptimizations? = nil,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceCampaignFieldOverrides.State? = nil,
            tags: [Amazon.Ads.Sponsored.Products.Global.CreateTag]? = nil
        ) {
            self.endDateTime = endDateTime
            self.name = name
            self.optimizations = optimizations
            self.startDateTime = startDateTime
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceCampaignFieldOverrides.State {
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

extension Amazon.Ads.Sponsored.Products.Global.CreateMarketplaceCampaignFieldOverrides {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

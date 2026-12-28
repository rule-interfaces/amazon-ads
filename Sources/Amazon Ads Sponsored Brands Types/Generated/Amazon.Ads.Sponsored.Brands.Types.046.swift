public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignUpdate: Hashable, Sendable, JSON.Coded {
        @Named("campaignId")
        public var campaignId: String
        public var budgets: [Amazon.Ads.Sponsored.Brands.CreateBudget]?
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var optimizations: Amazon.Ads.Sponsored.Brands.UpdateCampaignOptimizations?
        @Named("portfolioId")
        public var portfolioId: String?
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Amazon.Ads.Sponsored.Brands.CampaignUpdate.State?
        public var tags: [Amazon.Ads.Sponsored.Brands.CreateTag]?
        @Named("targetedPGDealId")
        public var targetedPgDealId: String?

        public init(
            campaignId: String,
            budgets: [Amazon.Ads.Sponsored.Brands.CreateBudget]? = nil,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            optimizations: Amazon.Ads.Sponsored.Brands.UpdateCampaignOptimizations? = nil,
            portfolioId: String? = nil,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Amazon.Ads.Sponsored.Brands.CampaignUpdate.State? = nil,
            tags: [Amazon.Ads.Sponsored.Brands.CreateTag]? = nil,
            targetedPgDealId: String? = nil
        ) {
            self.campaignId = campaignId
            self.budgets = budgets
            self.endDateTime = endDateTime
            self.name = name
            self.optimizations = optimizations
            self.portfolioId = portfolioId
            self.startDateTime = startDateTime
            self.state = state
            self.tags = tags
            self.targetedPgDealId = targetedPgDealId
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CampaignUpdate.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CampaignUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

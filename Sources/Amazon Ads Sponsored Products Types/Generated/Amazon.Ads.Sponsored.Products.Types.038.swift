public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignUpdate: Hashable, Sendable, JSON.Coded {
        @Named("campaignId")
        public var campaignId: String
        public var budgets: [Amazon.Ads.Sponsored.Products.CreateBudget]?
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var optimizations: Amazon.Ads.Sponsored.Products.UpdateCampaignOptimizations?
        @Named("portfolioId")
        public var portfolioId: String?
        @Named("siteRestrictions")
        public var siteRestrictions: [Amazon.Ads.Sponsored.Products.CampaignUpdate.SiteRestrictions]?
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Amazon.Ads.Sponsored.Products.CampaignUpdate.State?
        public var tags: [Amazon.Ads.Sponsored.Products.CreateTag]?

        public init(
            campaignId: String,
            budgets: [Amazon.Ads.Sponsored.Products.CreateBudget]? = nil,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            optimizations: Amazon.Ads.Sponsored.Products.UpdateCampaignOptimizations? = nil,
            portfolioId: String? = nil,
            siteRestrictions: [Amazon.Ads.Sponsored.Products.CampaignUpdate.SiteRestrictions]? = nil,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Amazon.Ads.Sponsored.Products.CampaignUpdate.State? = nil,
            tags: [Amazon.Ads.Sponsored.Products.CreateTag]? = nil
        ) {
            self.campaignId = campaignId
            self.budgets = budgets
            self.endDateTime = endDateTime
            self.name = name
            self.optimizations = optimizations
            self.portfolioId = portfolioId
            self.siteRestrictions = siteRestrictions
            self.startDateTime = startDateTime
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CampaignUpdate.SiteRestrictions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON_BUSINESS": .amazonBusiness
            case "AMAZON_HAUL": .amazonHaul
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazonBusiness: "AMAZON_BUSINESS"
        case .amazonHaul: "AMAZON_HAUL"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CampaignUpdate.State {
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

extension Amazon.Ads.Sponsored.Products.CampaignUpdate {
    public enum SiteRestrictions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonBusiness
        case amazonHaul
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.CampaignUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

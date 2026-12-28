public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignUpdate: Hashable, Sendable, JSON.Coded {
        @Named("campaignId")
        public var campaignId: String
        public var adomains: [String]?
        public var budgets: [Amazon.Ads.DSP.CreateBudget]?
        public var fees: [Amazon.Ads.DSP.CreateCampaignFee]?
        public var flights: [Amazon.Ads.DSP.CreateCampaignFlight]?
        public var frequencies: [Amazon.Ads.DSP.CreateFrequency]?
        public var name: String?
        public var optimizations: Amazon.Ads.DSP.UpdateCampaignOptimizations?
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String?
        @Named("skanAppId")
        public var skanAppId: String?
        public var state: Amazon.Ads.DSP.CampaignUpdate.State?
        public var tags: [Amazon.Ads.DSP.CreateTag]?

        public init(
            campaignId: String,
            adomains: [String]? = nil,
            budgets: [Amazon.Ads.DSP.CreateBudget]? = nil,
            fees: [Amazon.Ads.DSP.CreateCampaignFee]? = nil,
            flights: [Amazon.Ads.DSP.CreateCampaignFlight]? = nil,
            frequencies: [Amazon.Ads.DSP.CreateFrequency]? = nil,
            name: String? = nil,
            optimizations: Amazon.Ads.DSP.UpdateCampaignOptimizations? = nil,
            purchaseOrderNumber: String? = nil,
            skanAppId: String? = nil,
            state: Amazon.Ads.DSP.CampaignUpdate.State? = nil,
            tags: [Amazon.Ads.DSP.CreateTag]? = nil
        ) {
            self.campaignId = campaignId
            self.adomains = adomains
            self.budgets = budgets
            self.fees = fees
            self.flights = flights
            self.frequencies = frequencies
            self.name = name
            self.optimizations = optimizations
            self.purchaseOrderNumber = purchaseOrderNumber
            self.skanAppId = skanAppId
            self.state = state
            self.tags = tags
        }
    }
}

extension Amazon.Ads.DSP.CampaignUpdate.State {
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

extension Amazon.Ads.DSP.CampaignUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupUpdate: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("advertisedProductCategoryIds")
        public var advertisedProductCategoryIds: [String]?
        public var bid: Amazon.Ads.DSP.UpdateAdGroupBid?
        public var budgets: [Amazon.Ads.DSP.CreateBudget]?
        @Named("creativeRotationType")
        public var creativeRotationType: Amazon.Ads.DSP.AdGroupUpdate.CreativeRotationType?
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fees: [Amazon.Ads.DSP.CreateFee]?
        public var frequencies: [Amazon.Ads.DSP.CreateFrequency]?
        public var name: String?
        public var optimization: Amazon.Ads.DSP.UpdateOptimization?
        public var pacing: Amazon.Ads.DSP.UpdatePacing?
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String?
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Amazon.Ads.DSP.AdGroupUpdate.State?
        public var tags: [Amazon.Ads.DSP.CreateTag]?
        @Named("targetingSettings")
        public var targetingSettings: Amazon.Ads.DSP.UpdateTargetingSettings?

        public init(
            adGroupId: String,
            advertisedProductCategoryIds: [String]? = nil,
            bid: Amazon.Ads.DSP.UpdateAdGroupBid? = nil,
            budgets: [Amazon.Ads.DSP.CreateBudget]? = nil,
            creativeRotationType: Amazon.Ads.DSP.AdGroupUpdate.CreativeRotationType? = nil,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fees: [Amazon.Ads.DSP.CreateFee]? = nil,
            frequencies: [Amazon.Ads.DSP.CreateFrequency]? = nil,
            name: String? = nil,
            optimization: Amazon.Ads.DSP.UpdateOptimization? = nil,
            pacing: Amazon.Ads.DSP.UpdatePacing? = nil,
            purchaseOrderNumber: String? = nil,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Amazon.Ads.DSP.AdGroupUpdate.State? = nil,
            tags: [Amazon.Ads.DSP.CreateTag]? = nil,
            targetingSettings: Amazon.Ads.DSP.UpdateTargetingSettings? = nil
        ) {
            self.adGroupId = adGroupId
            self.advertisedProductCategoryIds = advertisedProductCategoryIds
            self.bid = bid
            self.budgets = budgets
            self.creativeRotationType = creativeRotationType
            self.endDateTime = endDateTime
            self.fees = fees
            self.frequencies = frequencies
            self.name = name
            self.optimization = optimization
            self.pacing = pacing
            self.purchaseOrderNumber = purchaseOrderNumber
            self.startDateTime = startDateTime
            self.state = state
            self.tags = tags
            self.targetingSettings = targetingSettings
        }
    }
}

extension Amazon.Ads.DSP.AdGroupUpdate.CreativeRotationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RANDOM": .random
            case "WEIGHTED": .weighted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .random: "RANDOM"
        case .weighted: "WEIGHTED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.AdGroupUpdate.State {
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

extension Amazon.Ads.DSP.AdGroupUpdate {
    public enum CreativeRotationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case random
        case weighted
        case other(String)
    }
}

extension Amazon.Ads.DSP.AdGroupUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

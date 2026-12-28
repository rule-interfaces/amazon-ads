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
    public struct AdGroup: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("adProduct")
        public let adProduct: Amazon.Ads.DSP.AdGroup.AdProduct
        @Named("advertisedProductCategoryIds")
        public var advertisedProductCategoryIds: [String]
        public var bid: Amazon.Ads.DSP.AdGroupBid
        @Named("campaignId")
        public var campaignId: String
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("creativeRotationType")
        public var creativeRotationType: Amazon.Ads.DSP.AdGroup.CreativeRotationType
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("inventoryType")
        public var inventoryType: Amazon.Ads.DSP.AdGroup.InventoryType
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var optimization: Amazon.Ads.DSP.Optimization
        public var pacing: Amazon.Ads.DSP.Pacing
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: Amazon.Ads.DSP.AdGroup.State
        @Named("targetingSettings")
        public var targetingSettings: Amazon.Ads.DSP.TargetingSettings
        public var budgets: [Amazon.Ads.DSP.Budget]?
        public var fees: [Amazon.Ads.DSP.Fee]?
        public var frequencies: [Amazon.Ads.DSP.Frequency]?
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String?
        public var status: Amazon.Ads.DSP.Status?
        public var tags: [Amazon.Ads.DSP.Tag]?

        public init(
            adGroupId: String,
            advertisedProductCategoryIds: [String],
            bid: Amazon.Ads.DSP.AdGroupBid,
            campaignId: String,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            creativeRotationType: Amazon.Ads.DSP.AdGroup.CreativeRotationType,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            inventoryType: Amazon.Ads.DSP.AdGroup.InventoryType,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            optimization: Amazon.Ads.DSP.Optimization,
            pacing: Amazon.Ads.DSP.Pacing,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Amazon.Ads.DSP.AdGroup.State,
            targetingSettings: Amazon.Ads.DSP.TargetingSettings,
            budgets: [Amazon.Ads.DSP.Budget]? = nil,
            fees: [Amazon.Ads.DSP.Fee]? = nil,
            frequencies: [Amazon.Ads.DSP.Frequency]? = nil,
            purchaseOrderNumber: String? = nil,
            status: Amazon.Ads.DSP.Status? = nil,
            tags: [Amazon.Ads.DSP.Tag]? = nil
        ) {
            self.adGroupId = adGroupId
            self.advertisedProductCategoryIds = advertisedProductCategoryIds
            self.bid = bid
            self.campaignId = campaignId
            self.creationDateTime = creationDateTime
            self.creativeRotationType = creativeRotationType
            self.endDateTime = endDateTime
            self.inventoryType = inventoryType
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.name = name
            self.optimization = optimization
            self.pacing = pacing
            self.startDateTime = startDateTime
            self.state = state
            self.targetingSettings = targetingSettings
            self.budgets = budgets
            self.fees = fees
            self.frequencies = frequencies
            self.purchaseOrderNumber = purchaseOrderNumber
            self.status = status
            self.tags = tags
            self.adProduct = .amazonDsp
        }

        private init(
            adGroupId: String,
            adProduct: Amazon.Ads.DSP.AdGroup.AdProduct,
            advertisedProductCategoryIds: [String],
            bid: Amazon.Ads.DSP.AdGroupBid,
            campaignId: String,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            creativeRotationType: Amazon.Ads.DSP.AdGroup.CreativeRotationType,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            inventoryType: Amazon.Ads.DSP.AdGroup.InventoryType,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            optimization: Amazon.Ads.DSP.Optimization,
            pacing: Amazon.Ads.DSP.Pacing,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Amazon.Ads.DSP.AdGroup.State,
            targetingSettings: Amazon.Ads.DSP.TargetingSettings,
            budgets: [Amazon.Ads.DSP.Budget]?,
            fees: [Amazon.Ads.DSP.Fee]?,
            frequencies: [Amazon.Ads.DSP.Frequency]?,
            purchaseOrderNumber: String?,
            status: Amazon.Ads.DSP.Status?,
            tags: [Amazon.Ads.DSP.Tag]?
        ) {
            self.adGroupId = adGroupId
            self.adProduct = adProduct
            self.advertisedProductCategoryIds = advertisedProductCategoryIds
            self.bid = bid
            self.campaignId = campaignId
            self.creationDateTime = creationDateTime
            self.creativeRotationType = creativeRotationType
            self.endDateTime = endDateTime
            self.inventoryType = inventoryType
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.name = name
            self.optimization = optimization
            self.pacing = pacing
            self.startDateTime = startDateTime
            self.state = state
            self.targetingSettings = targetingSettings
            self.budgets = budgets
            self.fees = fees
            self.frequencies = frequencies
            self.purchaseOrderNumber = purchaseOrderNumber
            self.status = status
            self.tags = tags
        }
    }
}

extension Amazon.Ads.DSP.AdGroup.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.AdGroup.CreativeRotationType {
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

extension Amazon.Ads.DSP.AdGroup.InventoryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AAP_MOBILE_APP": .aapMobileApp
            case "AMAZON_MOBILE_DISPLAY": .amazonMobileDisplay
            case "AUDIO": .audio
            case "AUDIO_AMAZON_DEAL": .audioAmazonDeal
            case "DISPLAY": .display
            case "LIVE_EVENTS": .liveEvents
            case "ONLINE_VIDEO": .onlineVideo
            case "PODCAST": .podcast
            case "STANDARD_DISPLAY": .standardDisplay
            case "STREAMING_TV": .streamingTv
            case "STREAMING_TV_AMAZON_DEAL": .streamingTvAmazonDeal
            case "VIDEO": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aapMobileApp: "AAP_MOBILE_APP"
        case .amazonMobileDisplay: "AMAZON_MOBILE_DISPLAY"
        case .audio: "AUDIO"
        case .audioAmazonDeal: "AUDIO_AMAZON_DEAL"
        case .display: "DISPLAY"
        case .liveEvents: "LIVE_EVENTS"
        case .onlineVideo: "ONLINE_VIDEO"
        case .podcast: "PODCAST"
        case .standardDisplay: "STANDARD_DISPLAY"
        case .streamingTv: "STREAMING_TV"
        case .streamingTvAmazonDeal: "STREAMING_TV_AMAZON_DEAL"
        case .video: "VIDEO"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.AdGroup.State {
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

extension Amazon.Ads.DSP.AdGroup {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonDsp = "AMAZON_DSP"
    }
}

extension Amazon.Ads.DSP.AdGroup {
    public enum CreativeRotationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case random
        case weighted
        case other(String)
    }
}

extension Amazon.Ads.DSP.AdGroup {
    public enum InventoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aapMobileApp
        case amazonMobileDisplay
        case audio
        case audioAmazonDeal
        case display
        case liveEvents
        case onlineVideo
        case podcast
        case standardDisplay
        case streamingTv
        case streamingTvAmazonDeal
        case video
        case other(String)
    }
}

extension Amazon.Ads.DSP.AdGroup {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

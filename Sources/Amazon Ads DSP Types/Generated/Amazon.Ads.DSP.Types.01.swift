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
    public struct AdGroupCreate: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.DSP.AdGroupCreate.AdProduct
        @Named("advertisedProductCategoryIds")
        public var advertisedProductCategoryIds: [String]
        public var bid: Amazon.Ads.DSP.CreateAdGroupBid
        @Named("campaignId")
        public var campaignId: String
        @Named("creativeRotationType")
        public var creativeRotationType: Amazon.Ads.DSP.AdGroupCreate.CreativeRotationType
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("inventoryType")
        public var inventoryType: Amazon.Ads.DSP.AdGroupCreate.InventoryType
        public var name: String
        public var optimization: Amazon.Ads.DSP.CreateOptimization
        public var pacing: Amazon.Ads.DSP.CreatePacing
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: Amazon.Ads.DSP.AdGroupCreate.State
        @Named("targetingSettings")
        public var targetingSettings: Amazon.Ads.DSP.CreateTargetingSettings
        public var budgets: [Amazon.Ads.DSP.CreateBudget]?
        public var fees: [Amazon.Ads.DSP.CreateFee]?
        public var frequencies: [Amazon.Ads.DSP.CreateFrequency]?
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String?
        public var tags: [Amazon.Ads.DSP.CreateTag]?

        public init(
            advertisedProductCategoryIds: [String],
            bid: Amazon.Ads.DSP.CreateAdGroupBid,
            campaignId: String,
            creativeRotationType: Amazon.Ads.DSP.AdGroupCreate.CreativeRotationType,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            inventoryType: Amazon.Ads.DSP.AdGroupCreate.InventoryType,
            name: String,
            optimization: Amazon.Ads.DSP.CreateOptimization,
            pacing: Amazon.Ads.DSP.CreatePacing,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Amazon.Ads.DSP.AdGroupCreate.State,
            targetingSettings: Amazon.Ads.DSP.CreateTargetingSettings,
            budgets: [Amazon.Ads.DSP.CreateBudget]? = nil,
            fees: [Amazon.Ads.DSP.CreateFee]? = nil,
            frequencies: [Amazon.Ads.DSP.CreateFrequency]? = nil,
            purchaseOrderNumber: String? = nil,
            tags: [Amazon.Ads.DSP.CreateTag]? = nil
        ) {
            self.advertisedProductCategoryIds = advertisedProductCategoryIds
            self.bid = bid
            self.campaignId = campaignId
            self.creativeRotationType = creativeRotationType
            self.endDateTime = endDateTime
            self.inventoryType = inventoryType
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
            self.tags = tags
            self.adProduct = .amazonDsp
        }

        private init(
            adProduct: Amazon.Ads.DSP.AdGroupCreate.AdProduct,
            advertisedProductCategoryIds: [String],
            bid: Amazon.Ads.DSP.CreateAdGroupBid,
            campaignId: String,
            creativeRotationType: Amazon.Ads.DSP.AdGroupCreate.CreativeRotationType,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            inventoryType: Amazon.Ads.DSP.AdGroupCreate.InventoryType,
            name: String,
            optimization: Amazon.Ads.DSP.CreateOptimization,
            pacing: Amazon.Ads.DSP.CreatePacing,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Amazon.Ads.DSP.AdGroupCreate.State,
            targetingSettings: Amazon.Ads.DSP.CreateTargetingSettings,
            budgets: [Amazon.Ads.DSP.CreateBudget]?,
            fees: [Amazon.Ads.DSP.CreateFee]?,
            frequencies: [Amazon.Ads.DSP.CreateFrequency]?,
            purchaseOrderNumber: String?,
            tags: [Amazon.Ads.DSP.CreateTag]?
        ) {
            self.adProduct = adProduct
            self.advertisedProductCategoryIds = advertisedProductCategoryIds
            self.bid = bid
            self.campaignId = campaignId
            self.creativeRotationType = creativeRotationType
            self.endDateTime = endDateTime
            self.inventoryType = inventoryType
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
            self.tags = tags
        }
    }
}

extension Amazon.Ads.DSP.AdGroupCreate.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.AdGroupCreate.CreativeRotationType {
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

extension Amazon.Ads.DSP.AdGroupCreate.InventoryType {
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

extension Amazon.Ads.DSP.AdGroupCreate.State {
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

extension Amazon.Ads.DSP.AdGroupCreate {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonDsp = "AMAZON_DSP"
    }
}

extension Amazon.Ads.DSP.AdGroupCreate {
    public enum CreativeRotationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case random
        case weighted
        case other(String)
    }
}

extension Amazon.Ads.DSP.AdGroupCreate {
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

extension Amazon.Ads.DSP.AdGroupCreate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

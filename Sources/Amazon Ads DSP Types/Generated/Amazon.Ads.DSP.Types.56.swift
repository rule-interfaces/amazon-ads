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
    public struct ForecastAdGroup: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String?
        @Named("adProduct")
        public var adProduct: String?
        @Named("advertisedProductCategoryIds")
        public var advertisedProductCategoryIds: [String]?
        public var bid: Amazon.Ads.DSP.AdGroupBid?
        public var budgets: [Amazon.Ads.DSP.Budget]?
        @Named("campaignId")
        public var campaignId: String?
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("creativeRotationType")
        public var creativeRotationType: Amazon.Ads.DSP.ForecastAdGroup.CreativeRotationType?
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fees: [Amazon.Ads.DSP.Fee]?
        public var frequencies: [Amazon.Ads.DSP.Frequency]?
        @Named("globalAdGroupId")
        public var globalAdGroupId: String?
        @Named("inventoryType")
        public var inventoryType: Amazon.Ads.DSP.ForecastAdGroup.InventoryType?
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("marketplaceConfigurations")
        public var marketplaceConfigurations: [JSON]?
        @Named("marketplaceScope")
        public var marketplaceScope: String?
        public var marketplaces: [Amazon.Ads.DSP.ForecastAdGroup.Marketplaces]?
        public var name: String?
        public var optimization: Amazon.Ads.DSP.Optimization?
        public var pacing: Amazon.Ads.DSP.Pacing?
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String?
        @Named("retailerId")
        public var retailerId: String?
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Amazon.Ads.DSP.ForecastAdGroup.State?
        public var status: Amazon.Ads.DSP.Status?
        public var tags: [Amazon.Ads.DSP.Tag]?
        @Named("targetingSettings")
        public var targetingSettings: Amazon.Ads.DSP.TargetingSettings?

        @inline(never)
        public init(
            adGroupId: String? = nil,
            adProduct: String? = nil,
            advertisedProductCategoryIds: [String]? = nil,
            bid: Amazon.Ads.DSP.AdGroupBid? = nil,
            budgets: [Amazon.Ads.DSP.Budget]? = nil,
            campaignId: String? = nil,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creativeRotationType: Amazon.Ads.DSP.ForecastAdGroup.CreativeRotationType? = nil,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fees: [Amazon.Ads.DSP.Fee]? = nil,
            frequencies: [Amazon.Ads.DSP.Frequency]? = nil,
            globalAdGroupId: String? = nil,
            inventoryType: Amazon.Ads.DSP.ForecastAdGroup.InventoryType? = nil,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            marketplaceConfigurations: [JSON]? = nil,
            marketplaceScope: String? = nil,
            marketplaces: [Amazon.Ads.DSP.ForecastAdGroup.Marketplaces]? = nil,
            name: String? = nil,
            optimization: Amazon.Ads.DSP.Optimization? = nil,
            pacing: Amazon.Ads.DSP.Pacing? = nil,
            purchaseOrderNumber: String? = nil,
            retailerId: String? = nil,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Amazon.Ads.DSP.ForecastAdGroup.State? = nil,
            status: Amazon.Ads.DSP.Status? = nil,
            tags: [Amazon.Ads.DSP.Tag]? = nil,
            targetingSettings: Amazon.Ads.DSP.TargetingSettings? = nil
        ) {
            self.adGroupId = adGroupId
            self.adProduct = adProduct
            self.advertisedProductCategoryIds = advertisedProductCategoryIds
            self.bid = bid
            self.budgets = budgets
            self.campaignId = campaignId
            self.creationDateTime = creationDateTime
            self.creativeRotationType = creativeRotationType
            self.endDateTime = endDateTime
            self.fees = fees
            self.frequencies = frequencies
            self.globalAdGroupId = globalAdGroupId
            self.inventoryType = inventoryType
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaceConfigurations = marketplaceConfigurations
            self.marketplaceScope = marketplaceScope
            self.marketplaces = marketplaces
            self.name = name
            self.optimization = optimization
            self.pacing = pacing
            self.purchaseOrderNumber = purchaseOrderNumber
            self.retailerId = retailerId
            self.startDateTime = startDateTime
            self.state = state
            self.status = status
            self.tags = tags
            self.targetingSettings = targetingSettings
        }
    }
}

extension Amazon.Ads.DSP.ForecastAdGroup.CreativeRotationType {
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

extension Amazon.Ads.DSP.ForecastAdGroup.InventoryType {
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

extension Amazon.Ads.DSP.ForecastAdGroup.Marketplaces {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AE": .ae
            case "AU": .au
            case "BR": .br
            case "CA": .ca
            case "DE": .de
            case "ES": .es
            case "FR": .fr
            case "GB": .gb
            case "IN": .`in`
            case "IT": .it
            case "JP": .jp
            case "MX": .mx
            case "NL": .nl
            case "SA": .sa
            case "SE": .se
            case "TR": .tr
            case "US": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ae: "AE"
        case .au: "AU"
        case .br: "BR"
        case .ca: "CA"
        case .de: "DE"
        case .es: "ES"
        case .fr: "FR"
        case .gb: "GB"
        case .`in`: "IN"
        case .it: "IT"
        case .jp: "JP"
        case .mx: "MX"
        case .nl: "NL"
        case .sa: "SA"
        case .se: "SE"
        case .tr: "TR"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.ForecastAdGroup.State {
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

extension Amazon.Ads.DSP.ForecastAdGroup {
    public enum CreativeRotationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case random
        case weighted
        case other(String)
    }
}

extension Amazon.Ads.DSP.ForecastAdGroup {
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

extension Amazon.Ads.DSP.ForecastAdGroup {
    public enum Marketplaces: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ae
        case au
        case br
        case ca
        case de
        case es
        case fr
        case gb
        case `in`
        case it
        case jp
        case mx
        case nl
        case sa
        case se
        case tr
        case us
        case other(String)
    }
}

extension Amazon.Ads.DSP.ForecastAdGroup {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForecastInsightsGroup: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        @Named("groupType")
        public var groupType: Amazon.Ads.DSP.ForecastInsightsGroup.GroupType
        @Named("insightsFeatures")
        public var insightsFeatures: [Amazon.Ads.DSP.ForecastInsightsGroup.InsightsFeatures]
        public var tag: String
        @Named("coldStartDealNames")
        public var coldStartDealNames: [String]?
        @Named("coldStartSegmentNames")
        public var coldStartSegmentNames: [String]?

        public init(
            displayName: String,
            groupType: Amazon.Ads.DSP.ForecastInsightsGroup.GroupType,
            insightsFeatures: [Amazon.Ads.DSP.ForecastInsightsGroup.InsightsFeatures],
            tag: String,
            coldStartDealNames: [String]? = nil,
            coldStartSegmentNames: [String]? = nil
        ) {
            self.displayName = displayName
            self.groupType = groupType
            self.insightsFeatures = insightsFeatures
            self.tag = tag
            self.coldStartDealNames = coldStartDealNames
            self.coldStartSegmentNames = coldStartSegmentNames
        }
    }
}

extension Amazon.Ads.DSP.ForecastInsightsGroup.GroupType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADGROUP": .adgroup
            case "CAMPAIGN": .campaign
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adgroup: "ADGROUP"
        case .campaign: "CAMPAIGN"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.ForecastInsightsGroup.InsightsFeatures {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CAMPAIGN_FREQUENCY_CAP": .campaignFrequencyCap
            case "LINE_ITEM_APPBLOCKING_TARGETING": .lineItemAppblockingTargeting
            case "LINE_ITEM_COLD_START_DEALS": .lineItemColdStartDeals
            case "LINE_ITEM_COLD_START_SEGMENTS": .lineItemColdStartSegments
            case "LINE_ITEM_CONTEXTUAL_TARGETING": .lineItemContextualTargeting
            case "LINE_ITEM_DOMAINLIST_TARGETING": .lineItemDomainlistTargeting
            case "LINE_ITEM_FREQUENCY_CAP": .lineItemFrequencyCap
            case "LINE_ITEM_GEO_TARGETING": .lineItemGeoTargeting
            case "LINE_ITEM_LARGE_TARGETING": .lineItemLargeTargeting
            case "LINE_ITEM_MAX_BID": .lineItemMaxBid
            case "LINE_ITEM_MOBILE_DEVICES_TARGETING": .lineItemMobileDevicesTargeting
            case "LINE_ITEM_NARROW_SEGMENTS": .lineItemNarrowSegments
            case "LINE_ITEM_SIMILAR_AUDIENCES": .lineItemSimilarAudiences
            case "LINE_ITEM_TOO_FAR_IN_FUTURE": .lineItemTooFarInFuture
            case "LINE_ITEM_UNSUPPORTED_CONTEXTUAL_TARGETING": .lineItemUnsupportedContextualTargeting
            case "LINE_ITEM_UNSUPPORTED_KEYWORD_TARGETING": .lineItemUnsupportedKeywordTargeting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .campaignFrequencyCap: "CAMPAIGN_FREQUENCY_CAP"
        case .lineItemAppblockingTargeting: "LINE_ITEM_APPBLOCKING_TARGETING"
        case .lineItemColdStartDeals: "LINE_ITEM_COLD_START_DEALS"
        case .lineItemColdStartSegments: "LINE_ITEM_COLD_START_SEGMENTS"
        case .lineItemContextualTargeting: "LINE_ITEM_CONTEXTUAL_TARGETING"
        case .lineItemDomainlistTargeting: "LINE_ITEM_DOMAINLIST_TARGETING"
        case .lineItemFrequencyCap: "LINE_ITEM_FREQUENCY_CAP"
        case .lineItemGeoTargeting: "LINE_ITEM_GEO_TARGETING"
        case .lineItemLargeTargeting: "LINE_ITEM_LARGE_TARGETING"
        case .lineItemMaxBid: "LINE_ITEM_MAX_BID"
        case .lineItemMobileDevicesTargeting: "LINE_ITEM_MOBILE_DEVICES_TARGETING"
        case .lineItemNarrowSegments: "LINE_ITEM_NARROW_SEGMENTS"
        case .lineItemSimilarAudiences: "LINE_ITEM_SIMILAR_AUDIENCES"
        case .lineItemTooFarInFuture: "LINE_ITEM_TOO_FAR_IN_FUTURE"
        case .lineItemUnsupportedContextualTargeting: "LINE_ITEM_UNSUPPORTED_CONTEXTUAL_TARGETING"
        case .lineItemUnsupportedKeywordTargeting: "LINE_ITEM_UNSUPPORTED_KEYWORD_TARGETING"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.ForecastInsightsGroup {
    public enum GroupType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adgroup
        case campaign
        case other(String)
    }
}

extension Amazon.Ads.DSP.ForecastInsightsGroup {
    public enum InsightsFeatures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case campaignFrequencyCap
        case lineItemAppblockingTargeting
        case lineItemColdStartDeals
        case lineItemColdStartSegments
        case lineItemContextualTargeting
        case lineItemDomainlistTargeting
        case lineItemFrequencyCap
        case lineItemGeoTargeting
        case lineItemLargeTargeting
        case lineItemMaxBid
        case lineItemMobileDevicesTargeting
        case lineItemNarrowSegments
        case lineItemSimilarAudiences
        case lineItemTooFarInFuture
        case lineItemUnsupportedContextualTargeting
        case lineItemUnsupportedKeywordTargeting
        case other(String)
    }
}

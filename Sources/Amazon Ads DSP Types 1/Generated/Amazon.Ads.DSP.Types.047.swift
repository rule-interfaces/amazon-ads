import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        @Named("deliveryStatus")
        public var deliveryStatus: Amazon.Ads.DSP.Status.DeliveryStatus
        @Named("deliveryReasons")
        public var deliveryReasons: [Amazon.Ads.DSP.Status.DeliveryReasons]?

        public init(deliveryStatus: Amazon.Ads.DSP.Status.DeliveryStatus, deliveryReasons: [Amazon.Ads.DSP.Status.DeliveryReasons]? = nil) {
            self.deliveryStatus = deliveryStatus
            self.deliveryReasons = deliveryReasons
        }
    }
}

extension Amazon.Ads.DSP.Status.DeliveryReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AD_CREATIVES_NOT_RUNNING": .adCreativesNotRunning
            case "AD_GROUPS_NOT_RUNNING": .adGroupsNotRunning
            case "AD_GROUP_ARCHIVED": .adGroupArchived
            case "AD_GROUP_ENDED": .adGroupEnded
            case "AD_GROUP_INELIGIBLE_GOAL_KPI": .adGroupIneligibleGoalKpi
            case "AD_GROUP_MISSING_CONVERSION_TRACKING_SELECTIONS": .adGroupMissingConversionTrackingSelections
            case "AD_GROUP_PAUSED": .adGroupPaused
            case "AD_GROUP_PENDING_START_DATE": .adGroupPendingStartDate
            case "AD_GROUP_POLICING_SUSPENDED": .adGroupPolicingSuspended
            case "AD_GROUP_TOO_FEW_CONVERSION_TRACKING_SELECTIONS": .adGroupTooFewConversionTrackingSelections
            case "AD_GROUP_TOO_MANY_CONVERSION_TRACKING_SELECTIONS": .adGroupTooManyConversionTrackingSelections
            case "AD_NOT_APPROVED_FOR_ALL_AD_GROUPS": .adNotApprovedForAllAdGroups
            case "AD_NOT_ASSOCIATED_WITH_AD_GROUP": .adNotAssociatedWithAdGroup
            case "AD_POLICING_PENDING_REVIEW": .adPolicingPendingReview
            case "AD_POLICING_SUSPENDED": .adPolicingSuspended
            case "CAMPAIGN_ARCHIVED": .campaignArchived
            case "CAMPAIGN_END_DATE_REACHED": .campaignEndDateReached
            case "CAMPAIGN_PAUSED": .campaignPaused
            case "CAMPAIGN_PENDING_START_DATE": .campaignPendingStartDate
            case "CAMPAIGN_POLICING_SUSPENDED": .campaignPolicingSuspended
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adCreativesNotRunning: "AD_CREATIVES_NOT_RUNNING"
        case .adGroupsNotRunning: "AD_GROUPS_NOT_RUNNING"
        case .adGroupArchived: "AD_GROUP_ARCHIVED"
        case .adGroupEnded: "AD_GROUP_ENDED"
        case .adGroupIneligibleGoalKpi: "AD_GROUP_INELIGIBLE_GOAL_KPI"
        case .adGroupMissingConversionTrackingSelections: "AD_GROUP_MISSING_CONVERSION_TRACKING_SELECTIONS"
        case .adGroupPaused: "AD_GROUP_PAUSED"
        case .adGroupPendingStartDate: "AD_GROUP_PENDING_START_DATE"
        case .adGroupPolicingSuspended: "AD_GROUP_POLICING_SUSPENDED"
        case .adGroupTooFewConversionTrackingSelections: "AD_GROUP_TOO_FEW_CONVERSION_TRACKING_SELECTIONS"
        case .adGroupTooManyConversionTrackingSelections: "AD_GROUP_TOO_MANY_CONVERSION_TRACKING_SELECTIONS"
        case .adNotApprovedForAllAdGroups: "AD_NOT_APPROVED_FOR_ALL_AD_GROUPS"
        case .adNotAssociatedWithAdGroup: "AD_NOT_ASSOCIATED_WITH_AD_GROUP"
        case .adPolicingPendingReview: "AD_POLICING_PENDING_REVIEW"
        case .adPolicingSuspended: "AD_POLICING_SUSPENDED"
        case .campaignArchived: "CAMPAIGN_ARCHIVED"
        case .campaignEndDateReached: "CAMPAIGN_END_DATE_REACHED"
        case .campaignPaused: "CAMPAIGN_PAUSED"
        case .campaignPendingStartDate: "CAMPAIGN_PENDING_START_DATE"
        case .campaignPolicingSuspended: "CAMPAIGN_POLICING_SUSPENDED"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Amazon.Ads.DSP.Status.DeliveryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELIVERING": .delivering
            case "LIMITED": .limited
            case "NOT_DELIVERING": .notDelivering
            case "UNAVAILABLE": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delivering: "DELIVERING"
        case .limited: "LIMITED"
        case .notDelivering: "NOT_DELIVERING"
        case .unavailable: "UNAVAILABLE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.Status {
    public enum DeliveryReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adCreativesNotRunning
        case adGroupsNotRunning
        case adGroupArchived
        case adGroupEnded
        case adGroupIneligibleGoalKpi
        case adGroupMissingConversionTrackingSelections
        case adGroupPaused
        case adGroupPendingStartDate
        case adGroupPolicingSuspended
        case adGroupTooFewConversionTrackingSelections
        case adGroupTooManyConversionTrackingSelections
        case adNotApprovedForAllAdGroups
        case adNotAssociatedWithAdGroup
        case adPolicingPendingReview
        case adPolicingSuspended
        case campaignArchived
        case campaignEndDateReached
        case campaignPaused
        case campaignPendingStartDate
        case campaignPolicingSuspended
        case other
        case otherValue(String)
    }
}

extension Amazon.Ads.DSP.Status {
    public enum DeliveryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delivering
        case limited
        case notDelivering
        case unavailable
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        @Named("deliveryStatus")
        public var deliveryStatus: Amazon.Ads.Sponsored.Brands.Status.DeliveryStatus
        @Named("deliveryReasons")
        public var deliveryReasons: [Amazon.Ads.Sponsored.Brands.Status.DeliveryReasons]?

        public init(deliveryStatus: Amazon.Ads.Sponsored.Brands.Status.DeliveryStatus, deliveryReasons: [Amazon.Ads.Sponsored.Brands.Status.DeliveryReasons]? = nil) {
            self.deliveryStatus = deliveryStatus
            self.deliveryReasons = deliveryReasons
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.Status.DeliveryReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADVERTISER_ARCHIVED": .advertiserArchived
            case "ADVERTISER_INELIGIBLE": .advertiserIneligible
            case "ADVERTISER_OUT_OF_BUDGET": .advertiserOutOfBudget
            case "ADVERTISER_OUT_OF_POSTPAY_CREDIT_LIMIT": .advertiserOutOfPostpayCreditLimit
            case "ADVERTISER_OUT_OF_POSTPAY_MONTHLY_BUDGET": .advertiserOutOfPostpayMonthlyBudget
            case "ADVERTISER_OUT_OF_PREPAY_BALANCE": .advertiserOutOfPrepayBalance
            case "ADVERTISER_PAUSED": .advertiserPaused
            case "ADVERTISER_PAYMENT_FAILURE": .advertiserPaymentFailure
            case "ADVERTISER_POLICING_PENDING_REVIEW": .advertiserPolicingPendingReview
            case "ADVERTISER_POLICING_SUSPENDED": .advertiserPolicingSuspended
            case "AD_ARCHIVED": .adArchived
            case "AD_CREATION_FAILED": .adCreationFailed
            case "AD_CREATION_IN_PROGRESS": .adCreationInProgress
            case "AD_GROUP_ARCHIVED": .adGroupArchived
            case "AD_GROUP_INCOMPLETE": .adGroupIncomplete
            case "AD_GROUP_LOW_BID": .adGroupLowBid
            case "AD_GROUP_PAUSED": .adGroupPaused
            case "AD_GROUP_PENDING_REVIEW": .adGroupPendingReview
            case "AD_GROUP_POLICING_PENDING_REVIEW": .adGroupPolicingPendingReview
            case "AD_GROUP_REJECTED": .adGroupRejected
            case "AD_INELIGIBLE": .adIneligible
            case "AD_MISSING_DECORATION": .adMissingDecoration
            case "AD_MISSING_IMAGE": .adMissingImage
            case "AD_NOT_DELIVERING": .adNotDelivering
            case "AD_PAUSED": .adPaused
            case "AD_POLICING_PENDING_REVIEW": .adPolicingPendingReview
            case "AD_POLICING_SUSPENDED": .adPolicingSuspended
            case "BRAND_INELIGIBLE": .brandIneligible
            case "CAMPAIGN_ARCHIVED": .campaignArchived
            case "CAMPAIGN_END_DATE_REACHED": .campaignEndDateReached
            case "CAMPAIGN_INCOMPLETE": .campaignIncomplete
            case "CAMPAIGN_OUT_OF_BUDGET": .campaignOutOfBudget
            case "CAMPAIGN_PAUSED": .campaignPaused
            case "CAMPAIGN_PENDING_REVIEW": .campaignPendingReview
            case "CAMPAIGN_PENDING_START_DATE": .campaignPendingStartDate
            case "CAMPAIGN_REJECTED": .campaignRejected
            case "CREATIVE_MISSING_ASSET": .creativeMissingAsset
            case "CREATIVE_PENDING_REVIEW": .creativePendingReview
            case "CREATIVE_REJECTED": .creativeRejected
            case "LANDING_PAGE_INELIGIBLE": .landingPageIneligible
            case "LANDING_PAGE_NOT_AVAILABLE": .landingPageNotAvailable
            case "OTHER": .other
            case "PORTFOLIO_ARCHIVED": .portfolioArchived
            case "PORTFOLIO_END_DATE_REACHED": .portfolioEndDateReached
            case "PORTFOLIO_OUT_OF_BUDGET": .portfolioOutOfBudget
            case "PORTFOLIO_PAUSED": .portfolioPaused
            case "PORTFOLIO_PENDING_START_DATE": .portfolioPendingStartDate
            case "STATUS_UNAVAILABLE": .statusUnavailable
            case "TARGET_ARCHIVED": .targetArchived
            case "TARGET_BLOCKED": .targetBlocked
            case "TARGET_PAUSED": .targetPaused
            case "TARGET_POLICING_SUSPENDED": .targetPolicingSuspended
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .advertiserArchived: "ADVERTISER_ARCHIVED"
        case .advertiserIneligible: "ADVERTISER_INELIGIBLE"
        case .advertiserOutOfBudget: "ADVERTISER_OUT_OF_BUDGET"
        case .advertiserOutOfPostpayCreditLimit: "ADVERTISER_OUT_OF_POSTPAY_CREDIT_LIMIT"
        case .advertiserOutOfPostpayMonthlyBudget: "ADVERTISER_OUT_OF_POSTPAY_MONTHLY_BUDGET"
        case .advertiserOutOfPrepayBalance: "ADVERTISER_OUT_OF_PREPAY_BALANCE"
        case .advertiserPaused: "ADVERTISER_PAUSED"
        case .advertiserPaymentFailure: "ADVERTISER_PAYMENT_FAILURE"
        case .advertiserPolicingPendingReview: "ADVERTISER_POLICING_PENDING_REVIEW"
        case .advertiserPolicingSuspended: "ADVERTISER_POLICING_SUSPENDED"
        case .adArchived: "AD_ARCHIVED"
        case .adCreationFailed: "AD_CREATION_FAILED"
        case .adCreationInProgress: "AD_CREATION_IN_PROGRESS"
        case .adGroupArchived: "AD_GROUP_ARCHIVED"
        case .adGroupIncomplete: "AD_GROUP_INCOMPLETE"
        case .adGroupLowBid: "AD_GROUP_LOW_BID"
        case .adGroupPaused: "AD_GROUP_PAUSED"
        case .adGroupPendingReview: "AD_GROUP_PENDING_REVIEW"
        case .adGroupPolicingPendingReview: "AD_GROUP_POLICING_PENDING_REVIEW"
        case .adGroupRejected: "AD_GROUP_REJECTED"
        case .adIneligible: "AD_INELIGIBLE"
        case .adMissingDecoration: "AD_MISSING_DECORATION"
        case .adMissingImage: "AD_MISSING_IMAGE"
        case .adNotDelivering: "AD_NOT_DELIVERING"
        case .adPaused: "AD_PAUSED"
        case .adPolicingPendingReview: "AD_POLICING_PENDING_REVIEW"
        case .adPolicingSuspended: "AD_POLICING_SUSPENDED"
        case .brandIneligible: "BRAND_INELIGIBLE"
        case .campaignArchived: "CAMPAIGN_ARCHIVED"
        case .campaignEndDateReached: "CAMPAIGN_END_DATE_REACHED"
        case .campaignIncomplete: "CAMPAIGN_INCOMPLETE"
        case .campaignOutOfBudget: "CAMPAIGN_OUT_OF_BUDGET"
        case .campaignPaused: "CAMPAIGN_PAUSED"
        case .campaignPendingReview: "CAMPAIGN_PENDING_REVIEW"
        case .campaignPendingStartDate: "CAMPAIGN_PENDING_START_DATE"
        case .campaignRejected: "CAMPAIGN_REJECTED"
        case .creativeMissingAsset: "CREATIVE_MISSING_ASSET"
        case .creativePendingReview: "CREATIVE_PENDING_REVIEW"
        case .creativeRejected: "CREATIVE_REJECTED"
        case .landingPageIneligible: "LANDING_PAGE_INELIGIBLE"
        case .landingPageNotAvailable: "LANDING_PAGE_NOT_AVAILABLE"
        case .other: "OTHER"
        case .portfolioArchived: "PORTFOLIO_ARCHIVED"
        case .portfolioEndDateReached: "PORTFOLIO_END_DATE_REACHED"
        case .portfolioOutOfBudget: "PORTFOLIO_OUT_OF_BUDGET"
        case .portfolioPaused: "PORTFOLIO_PAUSED"
        case .portfolioPendingStartDate: "PORTFOLIO_PENDING_START_DATE"
        case .statusUnavailable: "STATUS_UNAVAILABLE"
        case .targetArchived: "TARGET_ARCHIVED"
        case .targetBlocked: "TARGET_BLOCKED"
        case .targetPaused: "TARGET_PAUSED"
        case .targetPolicingSuspended: "TARGET_POLICING_SUSPENDED"
        case .otherValue(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.Status.DeliveryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELIVERING": .delivering
            case "NOT_DELIVERING": .notDelivering
            case "UNAVAILABLE": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delivering: "DELIVERING"
        case .notDelivering: "NOT_DELIVERING"
        case .unavailable: "UNAVAILABLE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.Status {
    public enum DeliveryReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advertiserArchived
        case advertiserIneligible
        case advertiserOutOfBudget
        case advertiserOutOfPostpayCreditLimit
        case advertiserOutOfPostpayMonthlyBudget
        case advertiserOutOfPrepayBalance
        case advertiserPaused
        case advertiserPaymentFailure
        case advertiserPolicingPendingReview
        case advertiserPolicingSuspended
        case adArchived
        case adCreationFailed
        case adCreationInProgress
        case adGroupArchived
        case adGroupIncomplete
        case adGroupLowBid
        case adGroupPaused
        case adGroupPendingReview
        case adGroupPolicingPendingReview
        case adGroupRejected
        case adIneligible
        case adMissingDecoration
        case adMissingImage
        case adNotDelivering
        case adPaused
        case adPolicingPendingReview
        case adPolicingSuspended
        case brandIneligible
        case campaignArchived
        case campaignEndDateReached
        case campaignIncomplete
        case campaignOutOfBudget
        case campaignPaused
        case campaignPendingReview
        case campaignPendingStartDate
        case campaignRejected
        case creativeMissingAsset
        case creativePendingReview
        case creativeRejected
        case landingPageIneligible
        case landingPageNotAvailable
        case other
        case portfolioArchived
        case portfolioEndDateReached
        case portfolioOutOfBudget
        case portfolioPaused
        case portfolioPendingStartDate
        case statusUnavailable
        case targetArchived
        case targetBlocked
        case targetPaused
        case targetPolicingSuspended
        case otherValue(String)
    }
}

extension Amazon.Ads.Sponsored.Brands.Status {
    public enum DeliveryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delivering
        case notDelivering
        case unavailable
        case other(String)
    }
}

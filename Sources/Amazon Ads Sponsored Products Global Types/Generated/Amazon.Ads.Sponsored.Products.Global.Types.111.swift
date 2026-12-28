import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusMarketplaceSetting: Hashable, Sendable, JSON.Coded {
        @Named("deliveryStatus")
        public var deliveryStatus: Amazon.Ads.Sponsored.Products.Global.StatusMarketplaceSetting.DeliveryStatus
        public var marketplace: Amazon.Ads.Sponsored.Products.Global.StatusMarketplaceSetting.Marketplace
        @Named("deliveryReasons")
        public var deliveryReasons: [Amazon.Ads.Sponsored.Products.Global.StatusMarketplaceSetting.DeliveryReasons]?

        public init(
            deliveryStatus: Amazon.Ads.Sponsored.Products.Global.StatusMarketplaceSetting.DeliveryStatus,
            marketplace: Amazon.Ads.Sponsored.Products.Global.StatusMarketplaceSetting.Marketplace,
            deliveryReasons: [Amazon.Ads.Sponsored.Products.Global.StatusMarketplaceSetting.DeliveryReasons]? = nil
        ) {
            self.deliveryStatus = deliveryStatus
            self.marketplace = marketplace
            self.deliveryReasons = deliveryReasons
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.StatusMarketplaceSetting.DeliveryReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADVERTISER_ARCHIVED": .advertiserArchived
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
            case "MODERATION_ADULT_NOVELTY_POLICY_VIOLATION": .moderationAdultNoveltyPolicyViolation
            case "MODERATION_ADULT_PRODUCT_POLICY_VIOLATION": .moderationAdultProductPolicyViolation
            case "MODERATION_ADULT_SOFTLINES_POLICY_VIOLATION": .moderationAdultSoftlinesPolicyViolation
            case "MODERATION_CLAIM_WEIGHTLOSS_POLICY_VIOLATION": .moderationClaimWeightlossPolicyViolation
            case "MODERATION_CONTENT_NUDITY_POLICY_VIOLATION": .moderationContentNudityPolicyViolation
            case "MODERATION_CONTENT_PROVOCATIVE_POLICY_VIOLATION": .moderationContentProvocativePolicyViolation
            case "MODERATION_CONTENT_SMOKING_POLICY_VIOLATION": .moderationContentSmokingPolicyViolation
            case "MODERATION_CRITICAL_EVENTS_POLICY_VIOLATION": .moderationCriticalEventsPolicyViolation
            case "MODERATION_ERROR_404": .moderationError404
            case "MODERATION_GRAPHICAL_SEXUAL_IMAGES_POLICY_VIOLATION": .moderationGraphicalSexualImagesPolicyViolation
            case "MODERATION_HFSS_PRODUCT_POLICY_VIOLATION": .moderationHfssProductPolicyViolation
            case "MODERATION_LANGUAGE_OFFENSIVE_POLICY_VIOLATION": .moderationLanguageOffensivePolicyViolation
            case "MODERATION_NOT_COMPLIANT_TO_AD_POLICY": .moderationNotCompliantToAdPolicy
            case "MODERATION_SMOKING_RELATED_POLICY_VIOLATION": .moderationSmokingRelatedPolicyViolation
            case "NOT_BUYABLE": .notBuyable
            case "NOT_IN_BUYBOX": .notInBuybox
            case "NOT_IN_POLICY": .notInPolicy
            case "NO_INVENTORY": .noInventory
            case "NO_PURCHASABLE_OFFER": .noPurchasableOffer
            case "OTHER": .other
            case "OUT_OF_REWARD_BUDGET": .outOfRewardBudget
            case "OUT_OF_STOCK": .outOfStock
            case "PIR_RULE_EXCLUDED": .pirRuleExcluded
            case "PORTFOLIO_ARCHIVED": .portfolioArchived
            case "PORTFOLIO_END_DATE_REACHED": .portfolioEndDateReached
            case "PORTFOLIO_OUT_OF_BUDGET": .portfolioOutOfBudget
            case "PORTFOLIO_PAUSED": .portfolioPaused
            case "PORTFOLIO_PENDING_START_DATE": .portfolioPendingStartDate
            case "SECURITY_SCAN_PENDING_REVIEW": .securityScanPendingReview
            case "SECURITY_SCAN_REJECTED": .securityScanRejected
            case "SPEND_LIMIT_EXCEEDED": .spendLimitExceeded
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
        case .moderationAdultNoveltyPolicyViolation: "MODERATION_ADULT_NOVELTY_POLICY_VIOLATION"
        case .moderationAdultProductPolicyViolation: "MODERATION_ADULT_PRODUCT_POLICY_VIOLATION"
        case .moderationAdultSoftlinesPolicyViolation: "MODERATION_ADULT_SOFTLINES_POLICY_VIOLATION"
        case .moderationClaimWeightlossPolicyViolation: "MODERATION_CLAIM_WEIGHTLOSS_POLICY_VIOLATION"
        case .moderationContentNudityPolicyViolation: "MODERATION_CONTENT_NUDITY_POLICY_VIOLATION"
        case .moderationContentProvocativePolicyViolation: "MODERATION_CONTENT_PROVOCATIVE_POLICY_VIOLATION"
        case .moderationContentSmokingPolicyViolation: "MODERATION_CONTENT_SMOKING_POLICY_VIOLATION"
        case .moderationCriticalEventsPolicyViolation: "MODERATION_CRITICAL_EVENTS_POLICY_VIOLATION"
        case .moderationError404: "MODERATION_ERROR_404"
        case .moderationGraphicalSexualImagesPolicyViolation: "MODERATION_GRAPHICAL_SEXUAL_IMAGES_POLICY_VIOLATION"
        case .moderationHfssProductPolicyViolation: "MODERATION_HFSS_PRODUCT_POLICY_VIOLATION"
        case .moderationLanguageOffensivePolicyViolation: "MODERATION_LANGUAGE_OFFENSIVE_POLICY_VIOLATION"
        case .moderationNotCompliantToAdPolicy: "MODERATION_NOT_COMPLIANT_TO_AD_POLICY"
        case .moderationSmokingRelatedPolicyViolation: "MODERATION_SMOKING_RELATED_POLICY_VIOLATION"
        case .notBuyable: "NOT_BUYABLE"
        case .notInBuybox: "NOT_IN_BUYBOX"
        case .notInPolicy: "NOT_IN_POLICY"
        case .noInventory: "NO_INVENTORY"
        case .noPurchasableOffer: "NO_PURCHASABLE_OFFER"
        case .other: "OTHER"
        case .outOfRewardBudget: "OUT_OF_REWARD_BUDGET"
        case .outOfStock: "OUT_OF_STOCK"
        case .pirRuleExcluded: "PIR_RULE_EXCLUDED"
        case .portfolioArchived: "PORTFOLIO_ARCHIVED"
        case .portfolioEndDateReached: "PORTFOLIO_END_DATE_REACHED"
        case .portfolioOutOfBudget: "PORTFOLIO_OUT_OF_BUDGET"
        case .portfolioPaused: "PORTFOLIO_PAUSED"
        case .portfolioPendingStartDate: "PORTFOLIO_PENDING_START_DATE"
        case .securityScanPendingReview: "SECURITY_SCAN_PENDING_REVIEW"
        case .securityScanRejected: "SECURITY_SCAN_REJECTED"
        case .spendLimitExceeded: "SPEND_LIMIT_EXCEEDED"
        case .statusUnavailable: "STATUS_UNAVAILABLE"
        case .targetArchived: "TARGET_ARCHIVED"
        case .targetBlocked: "TARGET_BLOCKED"
        case .targetPaused: "TARGET_PAUSED"
        case .targetPolicingSuspended: "TARGET_POLICING_SUSPENDED"
        case .otherValue(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.StatusMarketplaceSetting.DeliveryStatus {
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

extension Amazon.Ads.Sponsored.Products.Global.StatusMarketplaceSetting.Marketplace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AE": .ae
            case "AU": .au
            case "BE": .be
            case "BR": .br
            case "CA": .ca
            case "DE": .de
            case "EG": .eg
            case "ES": .es
            case "FR": .fr
            case "GB": .gb
            case "IN": .`in`
            case "IT": .it
            case "JP": .jp
            case "MX": .mx
            case "NL": .nl
            case "PL": .pl
            case "SA": .sa
            case "SE": .se
            case "SG": .sg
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
        case .be: "BE"
        case .br: "BR"
        case .ca: "CA"
        case .de: "DE"
        case .eg: "EG"
        case .es: "ES"
        case .fr: "FR"
        case .gb: "GB"
        case .`in`: "IN"
        case .it: "IT"
        case .jp: "JP"
        case .mx: "MX"
        case .nl: "NL"
        case .pl: "PL"
        case .sa: "SA"
        case .se: "SE"
        case .sg: "SG"
        case .tr: "TR"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.StatusMarketplaceSetting {
    public enum DeliveryReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advertiserArchived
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
        case moderationAdultNoveltyPolicyViolation
        case moderationAdultProductPolicyViolation
        case moderationAdultSoftlinesPolicyViolation
        case moderationClaimWeightlossPolicyViolation
        case moderationContentNudityPolicyViolation
        case moderationContentProvocativePolicyViolation
        case moderationContentSmokingPolicyViolation
        case moderationCriticalEventsPolicyViolation
        case moderationError404
        case moderationGraphicalSexualImagesPolicyViolation
        case moderationHfssProductPolicyViolation
        case moderationLanguageOffensivePolicyViolation
        case moderationNotCompliantToAdPolicy
        case moderationSmokingRelatedPolicyViolation
        case notBuyable
        case notInBuybox
        case notInPolicy
        case noInventory
        case noPurchasableOffer
        case other
        case outOfRewardBudget
        case outOfStock
        case pirRuleExcluded
        case portfolioArchived
        case portfolioEndDateReached
        case portfolioOutOfBudget
        case portfolioPaused
        case portfolioPendingStartDate
        case securityScanPendingReview
        case securityScanRejected
        case spendLimitExceeded
        case statusUnavailable
        case targetArchived
        case targetBlocked
        case targetPaused
        case targetPolicingSuspended
        case otherValue(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.StatusMarketplaceSetting {
    public enum DeliveryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delivering
        case limited
        case notDelivering
        case unavailable
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.StatusMarketplaceSetting {
    public enum Marketplace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ae
        case au
        case be
        case br
        case ca
        case de
        case eg
        case es
        case fr
        case gb
        case `in`
        case it
        case jp
        case mx
        case nl
        case pl
        case sa
        case se
        case sg
        case tr
        case us
        case other(String)
    }
}

public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandedKeywordsPricing: Hashable, Sendable, JSON.Coded {
        @Named("brandedKeywordsPricingId")
        public var brandedKeywordsPricingId: String
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var keywords: [String]
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("advertisingDealId")
        public var advertisingDealId: String?
        @Named("keywordsPricing")
        public var keywordsPricing: Amazon.Ads.Sponsored.Brands.KeywordsPricing?
        @Named("rejectedKeywords")
        public var rejectedKeywords: [Amazon.Ads.Sponsored.Brands.RejectedKeyword]?

        public init(
            brandedKeywordsPricingId: String,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            keywords: [String],
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            advertisingDealId: String? = nil,
            keywordsPricing: Amazon.Ads.Sponsored.Brands.KeywordsPricing? = nil,
            rejectedKeywords: [Amazon.Ads.Sponsored.Brands.RejectedKeyword]? = nil
        ) {
            self.brandedKeywordsPricingId = brandedKeywordsPricingId
            self.endDateTime = endDateTime
            self.keywords = keywords
            self.startDateTime = startDateTime
            self.advertisingDealId = advertisingDealId
            self.keywordsPricing = keywordsPricing
            self.rejectedKeywords = rejectedKeywords
        }
    }
}

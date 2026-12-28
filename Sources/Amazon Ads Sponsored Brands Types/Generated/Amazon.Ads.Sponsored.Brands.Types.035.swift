public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandedKeywordsPricingCreate: Hashable, Sendable, JSON.Coded {
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var keywords: [String]
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("advertisingDealId")
        public var advertisingDealId: String?

        public init(endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, keywords: [String], startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, advertisingDealId: String? = nil) {
            self.endDateTime = endDateTime
            self.keywords = keywords
            self.startDateTime = startDateTime
            self.advertisingDealId = advertisingDealId
        }
    }
}

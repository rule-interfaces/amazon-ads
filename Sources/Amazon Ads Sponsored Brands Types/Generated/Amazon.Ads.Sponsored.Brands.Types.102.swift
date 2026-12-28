import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationType: Hashable, Sendable, JSON.Coded {
        @Named("recommendationTypeId")
        public var recommendationTypeId: String
        @Named("recommendationTypeTitle")
        public var recommendationTypeTitle: String

        public init(recommendationTypeId: String, recommendationTypeTitle: String) {
            self.recommendationTypeId = recommendationTypeId
            self.recommendationTypeTitle = recommendationTypeTitle
        }
    }
}

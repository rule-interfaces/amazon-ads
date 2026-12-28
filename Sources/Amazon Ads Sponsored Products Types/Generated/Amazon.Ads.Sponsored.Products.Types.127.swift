import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAudienceBidAdjustment: Hashable, Sendable, JSON.Coded {
        @Named("audienceId")
        public var audienceId: String
        public var percentage: Int32

        public init(audienceId: String, percentage: Int32) {
            self.audienceId = audienceId
            self.percentage = percentage
        }
    }
}

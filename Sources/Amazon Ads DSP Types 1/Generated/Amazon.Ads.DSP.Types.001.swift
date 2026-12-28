import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var commitments: [Amazon.Ads.DSP.Commitment]?
        @Named("nextToken")
        public var nextToken: String?

        public init(commitments: [Amazon.Ads.DSP.Commitment]? = nil, nextToken: String? = nil) {
            self.commitments = commitments
            self.nextToken = nextToken
        }
    }
}

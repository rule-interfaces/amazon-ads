public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetSuccessResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        public var targets: [Amazon.Ads.DSP.Target]?

        public init(nextToken: String? = nil, targets: [Amazon.Ads.DSP.Target]? = nil) {
            self.nextToken = nextToken
            self.targets = targets
        }
    }
}

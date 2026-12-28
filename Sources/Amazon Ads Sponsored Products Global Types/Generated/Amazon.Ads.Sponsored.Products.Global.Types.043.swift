import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetSuccessResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        public var targets: [Amazon.Ads.Sponsored.Products.Global.Target]?

        public init(nextToken: String? = nil, targets: [Amazon.Ads.Sponsored.Products.Global.Target]? = nil) {
            self.nextToken = nextToken
            self.targets = targets
        }
    }
}

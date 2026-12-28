public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetPartialIndex: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.Ads.Sponsored.Products.Global.Error]
        public var index: Int32
        public var target: Amazon.Ads.Sponsored.Products.Global.Target

        public init(errors: [Amazon.Ads.Sponsored.Products.Global.Error], index: Int32, target: Amazon.Ads.Sponsored.Products.Global.Target) {
            self.errors = errors
            self.index = index
            self.target = target
        }
    }
}

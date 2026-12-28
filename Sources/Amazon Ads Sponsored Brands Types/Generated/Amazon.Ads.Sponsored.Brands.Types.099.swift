public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        public var index: Int32
        public var target: Amazon.Ads.Sponsored.Brands.Target

        public init(index: Int32, target: Amazon.Ads.Sponsored.Brands.Target) {
            self.index = index
            self.target = target
        }
    }
}

public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexedErrors: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.Ads.Sponsored.Products.Global.Error]
        public var index: Int32

        public init(errors: [Amazon.Ads.Sponsored.Products.Global.Error], index: Int32) {
            self.errors = errors
            self.index = index
        }
    }
}

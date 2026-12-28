public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexedErrors: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.Ads.Sponsored.Brands.Error]
        public var index: Int32

        public init(errors: [Amazon.Ads.Sponsored.Brands.Error], index: Int32) {
            self.errors = errors
            self.index = index
        }
    }
}

public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdAdGroupIdFilter: Hashable, Sendable, JSON.Coded {
        public var include: [String]

        public init(include: [String]) {
            self.include = include
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdAdIdFilter: Hashable, Sendable, JSON.Coded {
        public var include: [String]

        public init(include: [String]) {
            self.include = include
        }
    }
}

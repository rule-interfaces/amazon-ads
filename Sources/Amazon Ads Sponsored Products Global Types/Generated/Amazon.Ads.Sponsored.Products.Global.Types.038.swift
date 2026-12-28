public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetNegativeFilter: Hashable, Sendable, JSON.Coded {
        public var include: [Bool]

        public init(include: [Bool]) {
            self.include = include
        }
    }
}

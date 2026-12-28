public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertisingDealTargetAdvertisingDealIdFilter: Hashable, Sendable, JSON.Coded {
        public var include: [String]

        public init(include: [String]) {
            self.include = include
        }
    }
}

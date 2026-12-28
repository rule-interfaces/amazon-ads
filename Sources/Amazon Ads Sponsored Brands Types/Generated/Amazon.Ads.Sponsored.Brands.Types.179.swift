public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLandingPageAsins: Hashable, Sendable, JSON.Coded {
        public var asins: [String]

        public init(asins: [String]) {
            self.asins = asins
        }
    }
}

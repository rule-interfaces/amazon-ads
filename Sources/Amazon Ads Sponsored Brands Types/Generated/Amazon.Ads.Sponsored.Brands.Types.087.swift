import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAutoCreationSettings: Hashable, Sendable, JSON.Coded {
        @Named("autoCreateTargets")
        public var autoCreateTargets: Bool?

        public init(autoCreateTargets: Bool? = nil) {
            self.autoCreateTargets = autoCreateTargets
        }
    }
}

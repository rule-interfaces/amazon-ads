import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAutoCreationSettings: Hashable, Sendable, JSON.Coded {
        @Named("autoCreateTargets")
        public var autoCreateTargets: Bool

        public init(autoCreateTargets: Bool) {
            self.autoCreateTargets = autoCreateTargets
        }
    }
}

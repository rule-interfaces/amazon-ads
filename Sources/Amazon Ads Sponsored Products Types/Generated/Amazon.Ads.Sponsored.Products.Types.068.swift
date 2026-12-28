import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAutoCreationSettings: Hashable, Sendable, JSON.Coded {
        @Named("autoCreateTargets")
        public var autoCreateTargets: Bool
        @Named("autoManageCampaign")
        public var autoManageCampaign: Bool?

        public init(autoCreateTargets: Bool, autoManageCampaign: Bool? = nil) {
            self.autoCreateTargets = autoCreateTargets
            self.autoManageCampaign = autoManageCampaign
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAutoCreationSettings: Hashable, Sendable, JSON.Coded {
        @Named("autoManageCampaign")
        public var autoManageCampaign: Bool?

        public init(autoManageCampaign: Bool? = nil) {
            self.autoManageCampaign = autoManageCampaign
        }
    }
}

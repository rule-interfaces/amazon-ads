import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceStringValue: Hashable, Sendable, JSON.Coded {
        @Named("defaultValue")
        public var defaultValue: String?

        public init(defaultValue: String? = nil) {
            self.defaultValue = defaultValue
        }
    }
}

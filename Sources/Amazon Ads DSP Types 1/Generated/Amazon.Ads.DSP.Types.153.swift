import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAdvertiserDomainList: Hashable, Sendable, JSON.Coded {
        @Named("inheritFromAdvertiser")
        public var inheritFromAdvertiser: Bool

        public init(inheritFromAdvertiser: Bool) {
            self.inheritFromAdvertiser = inheritFromAdvertiser
        }
    }
}

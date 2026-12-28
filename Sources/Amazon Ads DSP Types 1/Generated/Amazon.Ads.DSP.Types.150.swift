import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDomainListTarget: Hashable, Sendable, JSON.Coded {
        @Named("domainListId")
        public var domainListId: String

        public init(domainListId: String) {
            self.domainListId = domainListId
        }
    }
}

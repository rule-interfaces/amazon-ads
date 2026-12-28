import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDomainNameTarget: Hashable, Sendable, JSON.Coded {
        @Named("domainName")
        public var domainName: String

        public init(domainName: String) {
            self.domainName = domainName
        }
    }
}

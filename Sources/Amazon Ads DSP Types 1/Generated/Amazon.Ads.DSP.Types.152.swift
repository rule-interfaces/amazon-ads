import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDomainFileTarget: Hashable, Sendable, JSON.Coded {
        @Named("domainFileKey")
        public var domainFileKey: String
        @Named("domainFileName")
        public var domainFileName: String

        public init(domainFileKey: String, domainFileName: String) {
            self.domainFileKey = domainFileKey
            self.domainFileName = domainFileName
        }
    }
}

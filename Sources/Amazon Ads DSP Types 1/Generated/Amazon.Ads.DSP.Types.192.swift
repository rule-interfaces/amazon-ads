import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainFileTarget: Hashable, Sendable, JSON.Coded {
        @Named("domainFileKey")
        public var domainFileKey: String
        @Named("domainFileName")
        public var domainFileName: String
        @Named("domainFileId")
        public var domainFileId: String?
        @Named("domainFileUrl")
        public var domainFileUrl: String?

        public init(domainFileKey: String, domainFileName: String, domainFileId: String? = nil, domainFileUrl: String? = nil) {
            self.domainFileKey = domainFileKey
            self.domainFileName = domainFileName
            self.domainFileId = domainFileId
            self.domainFileUrl = domainFileUrl
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdAssociationAdIdFilter: Hashable, Sendable, JSON.Coded {
        public var include: [String]

        public init(include: [String]) {
            self.include = include
        }
    }
}

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdAssociationSuccessResponse: Hashable, Sendable, JSON.Coded {
        @Named("adAssociations")
        public var adAssociations: [Amazon.Ads.DSP.AdAssociation]?
        @Named("nextToken")
        public var nextToken: String?

        public init(adAssociations: [Amazon.Ads.DSP.AdAssociation]? = nil, nextToken: String? = nil) {
            self.adAssociations = adAssociations
            self.nextToken = nextToken
        }
    }
}

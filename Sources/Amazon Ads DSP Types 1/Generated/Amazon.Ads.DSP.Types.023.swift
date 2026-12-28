import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        public var commitment: Amazon.Ads.DSP.Commitment
        public var index: Int32

        public init(commitment: Amazon.Ads.DSP.Commitment, index: Int32) {
            self.commitment = commitment
            self.index = index
        }
    }
}

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdAssociationMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        @Named("adAssociation")
        public var adAssociation: Amazon.Ads.DSP.AdAssociation
        public var index: Int32

        public init(adAssociation: Amazon.Ads.DSP.AdAssociation, index: Int32) {
            self.adAssociation = adAssociation
            self.index = index
        }
    }
}

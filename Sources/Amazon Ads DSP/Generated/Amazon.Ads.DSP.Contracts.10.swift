public import Amazon_Ads_DSP_Types
public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonAdsDSPContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CommitmentSpends: CommitmentSpends.Interface, Sendable {
        public protocol Interface {
            func retrieve(_ request: AmazonAdsDSPContracts.API.CommitmentSpends.Request.Retrieve) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CommitmentSpendMultiStatusResponse
        }
    }
}

extension AmazonAdsDSPContracts.API.CommitmentSpends: HTTP.Interface {}

extension AmazonAdsDSPContracts.API.CommitmentSpends.Retrieve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/retrieve/commitmentSpends/dsp"
        HTTP.Body.json(AmazonAdsDSPContracts.API.CommitmentSpends.Request.Retrieve.self)
    }
}

extension AmazonAdsDSPContracts.API.CommitmentSpends {
    public enum Request {}
}

extension AmazonAdsDSPContracts.API.CommitmentSpends.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retrieve: Hashable, Sendable, JSON.Coded {
        @Named("commitmentIds")
        public var commitmentIds: [Amazon.Ads.DSP.CommitmentSpendIdentifier]

        public init(commitmentIds: [Amazon.Ads.DSP.CommitmentSpendIdentifier]) {
            self.commitmentIds = commitmentIds
        }
    }
}

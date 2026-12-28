public import Amazon_Ads_DSP_Types
public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonAdsDSPContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commitments: Commitments.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AmazonAdsDSPContracts.API.Commitments.Request.ListQuery) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CommitmentSuccessResponse
            func create(_ request: AmazonAdsDSPContracts.API.Commitments.Request.Create) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CommitmentMultiStatusResponse
            func query(_ request: AmazonAdsDSPContracts.API.Commitments.Request.Query) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CommitmentSuccessResponse
            func retrieve(_ request: AmazonAdsDSPContracts.API.Commitments.Request.Retrieve) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CommitmentMultiStatusResponse
            func update(_ request: AmazonAdsDSPContracts.API.Commitments.Request.Update) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CommitmentMultiStatusResponse
        }
    }
}

extension AmazonAdsDSPContracts.API.Commitments: HTTP.Interface {}

extension AmazonAdsDSPContracts.API.Commitments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "adsApi/v1/commitments/dsp"
        HTTP.Query.form(AmazonAdsDSPContracts.API.Commitments.Request.ListQuery.self)
    }
}

extension AmazonAdsDSPContracts.API.Commitments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/commitments/dsp"
        HTTP.Body.json(AmazonAdsDSPContracts.API.Commitments.Request.Create.self)
    }
}

extension AmazonAdsDSPContracts.API.Commitments.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/commitments/dsp"
        HTTP.Body.json(AmazonAdsDSPContracts.API.Commitments.Request.Query.self)
    }
}

extension AmazonAdsDSPContracts.API.Commitments.Retrieve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/retrieve/commitments/dsp"
        HTTP.Body.json(AmazonAdsDSPContracts.API.Commitments.Request.Retrieve.self)
    }
}

extension AmazonAdsDSPContracts.API.Commitments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/commitments/dsp"
        HTTP.Body.json(AmazonAdsDSPContracts.API.Commitments.Request.Update.self)
    }
}

extension AmazonAdsDSPContracts.API.Commitments {
    public enum Request {}
}

extension AmazonAdsDSPContracts.API.Commitments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("nextToken")
        public var nextToken: String?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(nextToken: String? = nil, maxResults: Int32? = nil) {
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonAdsDSPContracts.API.Commitments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var commitments: [Amazon.Ads.DSP.CommitmentCreate]

        public init(commitments: [Amazon.Ads.DSP.CommitmentCreate]) {
            self.commitments = commitments
        }
    }
}

extension AmazonAdsDSPContracts.API.Commitments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("advertiserIdsFilter")
        public var advertiserIdsFilter: Amazon.Ads.DSP.CommitmentAdvertiserAccountIdFilter?
        @Named("campaignIdsFilter")
        public var campaignIdsFilter: Amazon.Ads.DSP.CommitmentCampaignIdFilter?
        @Named("commitmentIdFilter")
        public var commitmentIdFilter: Amazon.Ads.DSP.CommitmentCommitmentIdFilter?
        @Named("commitmentNameFilter")
        public var commitmentNameFilter: Amazon.Ads.DSP.CommitmentCommitmentNameFilter?
        @Named("dealIdsFilter")
        public var dealIdsFilter: Amazon.Ads.DSP.CommitmentAdvertisingDealIdFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?
        @Named("spendCalculationModeFilter")
        public var spendCalculationModeFilter: Amazon.Ads.DSP.CommitmentSpendCalculationModeFilter?

        public init(
            advertiserIdsFilter: Amazon.Ads.DSP.CommitmentAdvertiserAccountIdFilter? = nil,
            campaignIdsFilter: Amazon.Ads.DSP.CommitmentCampaignIdFilter? = nil,
            commitmentIdFilter: Amazon.Ads.DSP.CommitmentCommitmentIdFilter? = nil,
            commitmentNameFilter: Amazon.Ads.DSP.CommitmentCommitmentNameFilter? = nil,
            dealIdsFilter: Amazon.Ads.DSP.CommitmentAdvertisingDealIdFilter? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil,
            spendCalculationModeFilter: Amazon.Ads.DSP.CommitmentSpendCalculationModeFilter? = nil
        ) {
            self.advertiserIdsFilter = advertiserIdsFilter
            self.campaignIdsFilter = campaignIdsFilter
            self.commitmentIdFilter = commitmentIdFilter
            self.commitmentNameFilter = commitmentNameFilter
            self.dealIdsFilter = dealIdsFilter
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.spendCalculationModeFilter = spendCalculationModeFilter
        }
    }
}

extension AmazonAdsDSPContracts.API.Commitments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retrieve: Hashable, Sendable, JSON.Coded {
        @Named("commitmentIds")
        public var commitmentIds: [String]

        public init(commitmentIds: [String]) {
            self.commitmentIds = commitmentIds
        }
    }
}

extension AmazonAdsDSPContracts.API.Commitments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var commitments: [Amazon.Ads.DSP.CommitmentUpdate]

        public init(commitments: [Amazon.Ads.DSP.CommitmentUpdate]) {
            self.commitments = commitments
        }
    }
}

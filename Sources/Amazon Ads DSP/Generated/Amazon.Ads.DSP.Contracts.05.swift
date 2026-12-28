public import Amazon_Ads_DSP_Types
public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonAdsDSPContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Campaigns: Campaigns.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsDSPContracts.API.Campaigns.Request.CreateHeaders,
                _ request: AmazonAdsDSPContracts.API.Campaigns.Request.Create
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CampaignMultiStatusResponse
            func query(
                _ headers: AmazonAdsDSPContracts.API.Campaigns.Request.QueryHeaders,
                _ request: AmazonAdsDSPContracts.API.Campaigns.Request.Query
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CampaignSuccessResponse
            func update(
                _ headers: AmazonAdsDSPContracts.API.Campaigns.Request.UpdateHeaders,
                _ request: AmazonAdsDSPContracts.API.Campaigns.Request.Update
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CampaignMultiStatusResponse
        }
    }
}

extension AmazonAdsDSPContracts.API.Campaigns: HTTP.Interface {}

extension AmazonAdsDSPContracts.API.Campaigns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/campaigns"
        HTTP.Header.record(AmazonAdsDSPContracts.API.Campaigns.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.Campaigns.Request.Create.self)
    }
}

extension AmazonAdsDSPContracts.API.Campaigns.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/campaigns"
        HTTP.Header.record(AmazonAdsDSPContracts.API.Campaigns.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.Campaigns.Request.Query.self)
    }
}

extension AmazonAdsDSPContracts.API.Campaigns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/campaigns"
        HTTP.Header.record(AmazonAdsDSPContracts.API.Campaigns.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.Campaigns.Request.Update.self)
    }
}

extension AmazonAdsDSPContracts.API.Campaigns {
    public enum Request {}
}

extension AmazonAdsDSPContracts.API.Campaigns.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var campaigns: [Amazon.Ads.DSP.CampaignCreate]

        public init(campaigns: [Amazon.Ads.DSP.CampaignCreate]) {
            self.campaigns = campaigns
        }
    }
}

extension AmazonAdsDSPContracts.API.Campaigns.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.DSP.CampaignAdProductFilter
        @Named("campaignIdFilter")
        public var campaignIdFilter: Amazon.Ads.DSP.CampaignCampaignIdFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.DSP.CampaignStateFilter?

        public init(
            adProductFilter: Amazon.Ads.DSP.CampaignAdProductFilter,
            campaignIdFilter: Amazon.Ads.DSP.CampaignCampaignIdFilter? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil,
            stateFilter: Amazon.Ads.DSP.CampaignStateFilter? = nil
        ) {
            self.adProductFilter = adProductFilter
            self.campaignIdFilter = campaignIdFilter
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.stateFilter = stateFilter
        }
    }
}

extension AmazonAdsDSPContracts.API.Campaigns.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var campaigns: [Amazon.Ads.DSP.CampaignUpdate]

        public init(campaigns: [Amazon.Ads.DSP.CampaignUpdate]) {
            self.campaigns = campaigns
        }
    }
}

extension AmazonAdsDSPContracts.API.Campaigns.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.Campaigns.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Campaigns.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.Campaigns.Request.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Campaigns.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.Campaigns.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

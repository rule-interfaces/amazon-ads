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
    public struct AdGroups: AdGroups.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsDSPContracts.API.AdGroups.Request.CreateHeaders,
                _ request: AmazonAdsDSPContracts.API.AdGroups.Request.Create
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdGroupMultiStatusResponse
            func query(
                _ headers: AmazonAdsDSPContracts.API.AdGroups.Request.QueryHeaders,
                _ request: AmazonAdsDSPContracts.API.AdGroups.Request.Query
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdGroupSuccessResponse
            func update(
                _ headers: AmazonAdsDSPContracts.API.AdGroups.Request.UpdateHeaders,
                _ request: AmazonAdsDSPContracts.API.AdGroups.Request.Update
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdGroupMultiStatusResponse
        }
    }
}

extension AmazonAdsDSPContracts.API.AdGroups: HTTP.Interface {}

extension AmazonAdsDSPContracts.API.AdGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/adGroups"
        HTTP.Header.record(AmazonAdsDSPContracts.API.AdGroups.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.AdGroups.Request.Create.self)
    }
}

extension AmazonAdsDSPContracts.API.AdGroups.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/adGroups"
        HTTP.Header.record(AmazonAdsDSPContracts.API.AdGroups.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.AdGroups.Request.Query.self)
    }
}

extension AmazonAdsDSPContracts.API.AdGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/adGroups"
        HTTP.Header.record(AmazonAdsDSPContracts.API.AdGroups.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.AdGroups.Request.Update.self)
    }
}

extension AmazonAdsDSPContracts.API.AdGroups {
    public enum Request {}
}

extension AmazonAdsDSPContracts.API.AdGroups.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.AdGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: [Amazon.Ads.DSP.AdGroupCreate]

        public init(adGroups: [Amazon.Ads.DSP.AdGroupCreate]) {
            self.adGroups = adGroups
        }
    }
}

extension AmazonAdsDSPContracts.API.AdGroups.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.AdGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.DSP.AdGroupAdProductFilter
        @Named("adGroupIdFilter")
        public var adGroupIdFilter: Amazon.Ads.DSP.AdGroupAdGroupIdFilter?
        @Named("campaignIdFilter")
        public var campaignIdFilter: Amazon.Ads.DSP.AdGroupCampaignIdFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.DSP.AdGroupStateFilter?

        public init(
            adProductFilter: Amazon.Ads.DSP.AdGroupAdProductFilter,
            adGroupIdFilter: Amazon.Ads.DSP.AdGroupAdGroupIdFilter? = nil,
            campaignIdFilter: Amazon.Ads.DSP.AdGroupCampaignIdFilter? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil,
            stateFilter: Amazon.Ads.DSP.AdGroupStateFilter? = nil
        ) {
            self.adProductFilter = adProductFilter
            self.adGroupIdFilter = adGroupIdFilter
            self.campaignIdFilter = campaignIdFilter
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.stateFilter = stateFilter
        }
    }
}

extension AmazonAdsDSPContracts.API.AdGroups.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.AdGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: [Amazon.Ads.DSP.AdGroupUpdate]

        public init(adGroups: [Amazon.Ads.DSP.AdGroupUpdate]) {
            self.adGroups = adGroups
        }
    }
}

extension AmazonAdsDSPContracts.API.AdGroups.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.AdGroups.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.AdGroups.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.AdGroups.Request.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.AdGroups.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.AdGroups.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

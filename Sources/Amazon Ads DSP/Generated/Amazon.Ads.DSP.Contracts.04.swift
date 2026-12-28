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
    public struct Ads: Ads.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsDSPContracts.API.Ads.Request.CreateHeaders,
                _ request: AmazonAdsDSPContracts.API.Ads.Request.Create
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdMultiStatusResponse
            func query(
                _ headers: AmazonAdsDSPContracts.API.Ads.Request.QueryHeaders,
                _ request: AmazonAdsDSPContracts.API.Ads.Request.Query
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdSuccessResponse
            func update(
                _ headers: AmazonAdsDSPContracts.API.Ads.Request.UpdateHeaders,
                _ request: AmazonAdsDSPContracts.API.Ads.Request.Update
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdMultiStatusResponse
        }
    }
}

extension AmazonAdsDSPContracts.API.Ads: HTTP.Interface {}

extension AmazonAdsDSPContracts.API.Ads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/ads"
        HTTP.Header.record(AmazonAdsDSPContracts.API.Ads.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.Ads.Request.Create.self)
    }
}

extension AmazonAdsDSPContracts.API.Ads.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/ads"
        HTTP.Header.record(AmazonAdsDSPContracts.API.Ads.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.Ads.Request.Query.self)
    }
}

extension AmazonAdsDSPContracts.API.Ads.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/ads"
        HTTP.Header.record(AmazonAdsDSPContracts.API.Ads.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.Ads.Request.Update.self)
    }
}

extension AmazonAdsDSPContracts.API.Ads {
    public enum Request {}
}

extension AmazonAdsDSPContracts.API.Ads.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Ads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ads: [Amazon.Ads.DSP.AdCreate]

        public init(ads: [Amazon.Ads.DSP.AdCreate]) {
            self.ads = ads
        }
    }
}

extension AmazonAdsDSPContracts.API.Ads.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Ads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.DSP.AdAdProductFilter
        @Named("adIdFilter")
        public var adIdFilter: Amazon.Ads.DSP.AdAdIdFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(adProductFilter: Amazon.Ads.DSP.AdAdProductFilter, adIdFilter: Amazon.Ads.DSP.AdAdIdFilter? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.adProductFilter = adProductFilter
            self.adIdFilter = adIdFilter
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonAdsDSPContracts.API.Ads.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Ads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ads: [Amazon.Ads.DSP.AdUpdate]

        public init(ads: [Amazon.Ads.DSP.AdUpdate]) {
            self.ads = ads
        }
    }
}

extension AmazonAdsDSPContracts.API.Ads.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.Ads.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Ads.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.Ads.Request.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Ads.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.Ads.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

public import Amazon_Ads_DSP_Types
public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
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
    public struct AdAssociations: AdAssociations.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsDSPContracts.API.AdAssociations.Request.CreateHeaders,
                _ request: AmazonAdsDSPContracts.API.AdAssociations.Request.Create
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdAssociationMultiStatusResponse
            func delete(
                _ headers: AmazonAdsDSPContracts.API.AdAssociations.Request.DeleteHeaders,
                _ request: AmazonAdsDSPContracts.API.AdAssociations.Request.Delete
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdAssociationMultiStatusResponse
            func query(
                _ headers: AmazonAdsDSPContracts.API.AdAssociations.Request.QueryHeaders,
                _ request: AmazonAdsDSPContracts.API.AdAssociations.Request.Query
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdAssociationSuccessResponse
            func update(
                _ headers: AmazonAdsDSPContracts.API.AdAssociations.Request.UpdateHeaders,
                _ request: AmazonAdsDSPContracts.API.AdAssociations.Request.Update
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdAssociationMultiStatusResponse
        }
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations: HTTP.Interface {}

extension AmazonAdsDSPContracts.API.AdAssociations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/adAssociations"
        HTTP.Header.record(AmazonAdsDSPContracts.API.AdAssociations.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.AdAssociations.Request.Create.self)
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/delete/adAssociations"
        HTTP.Header.record(AmazonAdsDSPContracts.API.AdAssociations.Request.DeleteHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.AdAssociations.Request.Delete.self)
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/adAssociations"
        HTTP.Header.record(AmazonAdsDSPContracts.API.AdAssociations.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.AdAssociations.Request.Query.self)
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/adAssociations"
        HTTP.Header.record(AmazonAdsDSPContracts.API.AdAssociations.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.AdAssociations.Request.Update.self)
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations {
    public enum Request {}
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("adAssociations")
        public var adAssociations: [Amazon.Ads.DSP.AdAssociationCreate]

        public init(adAssociations: [Amazon.Ads.DSP.AdAssociationCreate]) {
            self.adAssociations = adAssociations
        }
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("adAssociationIds")
        public var adAssociationIds: [String]

        public init(adAssociationIds: [String]) {
            self.adAssociationIds = adAssociationIds
        }
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adAssociationIdFilter")
        public var adAssociationIdFilter: Amazon.Ads.DSP.AdAssociationAdAssociationIdFilter?
        @Named("adGroupIdFilter")
        public var adGroupIdFilter: Amazon.Ads.DSP.AdAssociationAdGroupIdFilter?
        @Named("adIdFilter")
        public var adIdFilter: Amazon.Ads.DSP.AdAssociationAdIdFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            adAssociationIdFilter: Amazon.Ads.DSP.AdAssociationAdAssociationIdFilter? = nil,
            adGroupIdFilter: Amazon.Ads.DSP.AdAssociationAdGroupIdFilter? = nil,
            adIdFilter: Amazon.Ads.DSP.AdAssociationAdIdFilter? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil
        ) {
            self.adAssociationIdFilter = adAssociationIdFilter
            self.adGroupIdFilter = adGroupIdFilter
            self.adIdFilter = adIdFilter
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("adAssociations")
        public var adAssociations: [Amazon.Ads.DSP.AdAssociationUpdate]

        public init(adAssociations: [Amazon.Ads.DSP.AdAssociationUpdate]) {
            self.adAssociations = adAssociations
        }
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request.DeleteHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.AdAssociations.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

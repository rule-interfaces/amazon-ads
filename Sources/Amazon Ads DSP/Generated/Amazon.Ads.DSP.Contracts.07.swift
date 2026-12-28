public import Amazon_Ads_DSP_Types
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
    public struct LocationIndexes: LocationIndexes.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsDSPContracts.API.LocationIndexes.Request.CreateHeaders,
                _ request: AmazonAdsDSPContracts.API.LocationIndexes.Request.Create
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.LocationIndexMultiStatusResponse
            func list(
                _ query: AmazonAdsDSPContracts.API.LocationIndexes.Request.ListQuery,
                _ headers: AmazonAdsDSPContracts.API.LocationIndexes.Request.ListHeaders
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.LocationIndexSuccessResponse
            func retrieve(
                _ headers: AmazonAdsDSPContracts.API.LocationIndexes.Request.RetrieveHeaders,
                _ request: AmazonAdsDSPContracts.API.LocationIndexes.Request.Retrieve
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.LocationIndexMultiStatusResponse
            func update(
                _ headers: AmazonAdsDSPContracts.API.LocationIndexes.Request.UpdateHeaders,
                _ request: AmazonAdsDSPContracts.API.LocationIndexes.Request.Update
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.LocationIndexMultiStatusResponse
        }
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes: HTTP.Interface {}

extension AmazonAdsDSPContracts.API.LocationIndexes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/locationIndexes"
        HTTP.Header.record(AmazonAdsDSPContracts.API.LocationIndexes.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.LocationIndexes.Request.Create.self)
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "adsApi/v1/locationIndexes"
        HTTP.Query.form(AmazonAdsDSPContracts.API.LocationIndexes.Request.ListQuery.self)
        HTTP.Header.record(AmazonAdsDSPContracts.API.LocationIndexes.Request.ListHeaders.self)
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Retrieve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/retrieve/locationIndexes"
        HTTP.Header.record(AmazonAdsDSPContracts.API.LocationIndexes.Request.RetrieveHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.LocationIndexes.Request.Retrieve.self)
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/locationIndexes"
        HTTP.Header.record(AmazonAdsDSPContracts.API.LocationIndexes.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.LocationIndexes.Request.Update.self)
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes {
    public enum Request {}
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var manager: String?

        public init(account: String? = nil, manager: String? = nil) {
            self.account = account
            self.manager = manager
        }
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("locationIndexes")
        public var locationIndexes: [Amazon.Ads.DSP.LocationIndexCreate]

        public init(locationIndexes: [Amazon.Ads.DSP.LocationIndexCreate]) {
            self.locationIndexes = locationIndexes
        }
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request {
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

extension AmazonAdsDSPContracts.API.LocationIndexes.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var manager: String?

        public init(account: String? = nil, manager: String? = nil) {
            self.account = account
            self.manager = manager
        }
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request {
    public struct RetrieveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var manager: String?

        public init(account: String? = nil, manager: String? = nil) {
            self.account = account
            self.manager = manager
        }
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retrieve: Hashable, Sendable, JSON.Coded {
        @Named("indexIds")
        public var indexIds: [String]

        public init(indexIds: [String]) {
            self.indexIds = indexIds
        }
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var manager: String?

        public init(account: String? = nil, manager: String? = nil) {
            self.account = account
            self.manager = manager
        }
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("locationIndexes")
        public var locationIndexes: [Amazon.Ads.DSP.LocationIndexUpdate]

        public init(locationIndexes: [Amazon.Ads.DSP.LocationIndexUpdate]) {
            self.locationIndexes = locationIndexes
        }
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Ads-Manager-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, manager: values.manager)
    }

    public var values: Values { .init(account: account, manager: manager) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String?
        @Named("Amazon-Ads-Manager-AccountId")
        public var manager: String?

        public init(account: String? = nil, manager: String? = nil) {
            self.account = account
            self.manager = manager
        }
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request.ListHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Ads-Manager-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, manager: values.manager)
    }

    public var values: Values { .init(account: account, manager: manager) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String?
        @Named("Amazon-Ads-Manager-AccountId")
        public var manager: String?

        public init(account: String? = nil, manager: String? = nil) {
            self.account = account
            self.manager = manager
        }
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request.RetrieveHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Ads-Manager-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, manager: values.manager)
    }

    public var values: Values { .init(account: account, manager: manager) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request.RetrieveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String?
        @Named("Amazon-Ads-Manager-AccountId")
        public var manager: String?

        public init(account: String? = nil, manager: String? = nil) {
            self.account = account
            self.manager = manager
        }
    }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Ads-Manager-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, manager: values.manager)
    }

    public var values: Values { .init(account: account, manager: manager) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.LocationIndexes.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String?
        @Named("Amazon-Ads-Manager-AccountId")
        public var manager: String?

        public init(account: String? = nil, manager: String? = nil) {
            self.account = account
            self.manager = manager
        }
    }
}

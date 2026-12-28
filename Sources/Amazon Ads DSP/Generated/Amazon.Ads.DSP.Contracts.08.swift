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
    public struct Targets: Targets.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsDSPContracts.API.Targets.Request.CreateHeaders,
                _ request: AmazonAdsDSPContracts.API.Targets.Request.Create
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.TargetMultiStatusResponse
            func delete(
                _ headers: AmazonAdsDSPContracts.API.Targets.Request.DeleteHeaders,
                _ request: AmazonAdsDSPContracts.API.Targets.Request.Delete
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.TargetMultiStatusResponse
            func query(
                _ headers: AmazonAdsDSPContracts.API.Targets.Request.QueryHeaders,
                _ request: AmazonAdsDSPContracts.API.Targets.Request.Query
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.TargetSuccessResponse
        }
    }
}

extension AmazonAdsDSPContracts.API.Targets: HTTP.Interface {}

extension AmazonAdsDSPContracts.API.Targets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/targets"
        HTTP.Header.record(AmazonAdsDSPContracts.API.Targets.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.Targets.Request.Create.self)
    }
}

extension AmazonAdsDSPContracts.API.Targets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/delete/targets"
        HTTP.Header.record(AmazonAdsDSPContracts.API.Targets.Request.DeleteHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.Targets.Request.Delete.self)
    }
}

extension AmazonAdsDSPContracts.API.Targets.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/targets"
        HTTP.Header.record(AmazonAdsDSPContracts.API.Targets.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.Targets.Request.Query.self)
    }
}

extension AmazonAdsDSPContracts.API.Targets {
    public enum Request {}
}

extension AmazonAdsDSPContracts.API.Targets.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var targets: [Amazon.Ads.DSP.TargetCreate]

        public init(targets: [Amazon.Ads.DSP.TargetCreate]) {
            self.targets = targets
        }
    }
}

extension AmazonAdsDSPContracts.API.Targets.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("targetIds")
        public var targetIds: [String]

        public init(targetIds: [String]) {
            self.targetIds = targetIds
        }
    }
}

extension AmazonAdsDSPContracts.API.Targets.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.DSP.TargetAdProductFilter
        @Named("adGroupIdFilter")
        public var adGroupIdFilter: Amazon.Ads.DSP.TargetAdGroupIdFilter?
        @Named("inventorySourceIdFilter")
        public var inventorySourceIdFilter: Amazon.Ads.DSP.TargetMarketplaceStringValueFilter?
        @Named("inventorySourceTypeFilter")
        public var inventorySourceTypeFilter: Amazon.Ads.DSP.TargetInventorySourceTypeFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.DSP.TargetStateFilter?
        @Named("targetTypeFilter")
        public var targetTypeFilter: Amazon.Ads.DSP.TargetTargetTypeFilter?

        public init(
            adProductFilter: Amazon.Ads.DSP.TargetAdProductFilter,
            adGroupIdFilter: Amazon.Ads.DSP.TargetAdGroupIdFilter? = nil,
            inventorySourceIdFilter: Amazon.Ads.DSP.TargetMarketplaceStringValueFilter? = nil,
            inventorySourceTypeFilter: Amazon.Ads.DSP.TargetInventorySourceTypeFilter? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil,
            stateFilter: Amazon.Ads.DSP.TargetStateFilter? = nil,
            targetTypeFilter: Amazon.Ads.DSP.TargetTargetTypeFilter? = nil
        ) {
            self.adProductFilter = adProductFilter
            self.adGroupIdFilter = adGroupIdFilter
            self.inventorySourceIdFilter = inventorySourceIdFilter
            self.inventorySourceTypeFilter = inventorySourceTypeFilter
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.stateFilter = stateFilter
            self.targetTypeFilter = targetTypeFilter
        }
    }
}

extension AmazonAdsDSPContracts.API.Targets.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.Targets.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Targets.Request.DeleteHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.Targets.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.Targets.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.Targets.Request.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

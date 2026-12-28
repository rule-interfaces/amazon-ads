public import Amazon_Ads_Sponsored_Products_Global_Types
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

extension AmazonAdsSponsoredProductsGlobalContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AdExtensions: AdExtensions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdExtensionMultiStatusResponseWithPartialErrors
            func query(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdExtensionSuccessResponse
            func update(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.UpdateHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.Update
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdExtensionMultiStatusResponseWithPartialErrors
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions: HTTP.Interface {}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/adExtensions"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.Create.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/adExtensions"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.Query.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/adExtensions"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.Update.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions {
    public enum Request {}
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("adExtensions")
        public var adExtensions: [Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate]

        public init(adExtensions: [Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate]) {
            self.adExtensions = adExtensions
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adExtensionIdFilter")
        public var adExtensionIdFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdExtensionIdFilter?
        @Named("adExtensionStatusFilter")
        public var adExtensionStatusFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdExtensionStatusFilter?
        @Named("adExtensionTypeFilter")
        public var adExtensionTypeFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdExtensionTypeFilter?
        @Named("adGroupIdFilter")
        public var adGroupIdFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdGroupIdFilter?
        @Named("adIdFilter")
        public var adIdFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdIdFilter?
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdProductFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionStateFilter?

        public init(
            adExtensionIdFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdExtensionIdFilter? = nil,
            adExtensionStatusFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdExtensionStatusFilter? = nil,
            adExtensionTypeFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdExtensionTypeFilter? = nil,
            adGroupIdFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdGroupIdFilter? = nil,
            adIdFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdIdFilter? = nil,
            adProductFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdProductFilter? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil,
            stateFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionStateFilter? = nil
        ) {
            self.adExtensionIdFilter = adExtensionIdFilter
            self.adExtensionStatusFilter = adExtensionStatusFilter
            self.adExtensionTypeFilter = adExtensionTypeFilter
            self.adGroupIdFilter = adGroupIdFilter
            self.adIdFilter = adIdFilter
            self.adProductFilter = adProductFilter
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.stateFilter = stateFilter
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("adExtensions")
        public var adExtensions: [Amazon.Ads.Sponsored.Products.Global.AdExtensionUpdate]

        public init(adExtensions: [Amazon.Ads.Sponsored.Products.Global.AdExtensionUpdate]) {
            self.adExtensions = adExtensions
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

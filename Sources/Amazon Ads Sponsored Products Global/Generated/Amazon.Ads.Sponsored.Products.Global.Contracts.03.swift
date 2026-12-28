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
    public struct Ads: Ads.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdMultiStatusResponseWithPartialErrors
            func delete(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.DeleteHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Delete
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdMultiStatusResponseWithPartialErrors
            func query(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdSuccessResponse
            func update(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.UpdateHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Update
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdMultiStatusResponseWithPartialErrors
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads: HTTP.Interface {}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/ads"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Create.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/delete/ads"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.DeleteHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Delete.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/ads"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Query.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/ads"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Update.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads {
    public enum Request {}
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ads: [Amazon.Ads.Sponsored.Products.Global.AdCreate]

        public init(ads: [Amazon.Ads.Sponsored.Products.Global.AdCreate]) {
            self.ads = ads
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("adIds")
        public var adIds: [String]

        public init(adIds: [String]) {
            self.adIds = adIds
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.Sponsored.Products.Global.AdAdProductFilter
        @Named("adGroupIdFilter")
        public var adGroupIdFilter: Amazon.Ads.Sponsored.Products.Global.AdAdGroupIdFilter?
        @Named("adIdFilter")
        public var adIdFilter: Amazon.Ads.Sponsored.Products.Global.AdAdIdFilter?
        @Named("marketplaceScopeFilter")
        public var marketplaceScopeFilter: Amazon.Ads.Sponsored.Products.Global.AdMarketplaceScopeFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.Sponsored.Products.Global.AdStateFilter?

        public init(
            adProductFilter: Amazon.Ads.Sponsored.Products.Global.AdAdProductFilter,
            adGroupIdFilter: Amazon.Ads.Sponsored.Products.Global.AdAdGroupIdFilter? = nil,
            adIdFilter: Amazon.Ads.Sponsored.Products.Global.AdAdIdFilter? = nil,
            marketplaceScopeFilter: Amazon.Ads.Sponsored.Products.Global.AdMarketplaceScopeFilter? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil,
            stateFilter: Amazon.Ads.Sponsored.Products.Global.AdStateFilter? = nil
        ) {
            self.adProductFilter = adProductFilter
            self.adGroupIdFilter = adGroupIdFilter
            self.adIdFilter = adIdFilter
            self.marketplaceScopeFilter = marketplaceScopeFilter
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.stateFilter = stateFilter
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ads: [Amazon.Ads.Sponsored.Products.Global.AdUpdate]

        public init(ads: [Amazon.Ads.Sponsored.Products.Global.AdUpdate]) {
            self.ads = ads
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.DeleteHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

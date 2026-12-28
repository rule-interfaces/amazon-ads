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
    public struct AdGroups: AdGroups.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdGroupMultiStatusResponseWithPartialErrors
            func delete(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.DeleteHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Delete
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdGroupMultiStatusResponseWithPartialErrors
            func query(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdGroupSuccessResponse
            func update(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.UpdateHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Update
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdGroupMultiStatusResponseWithPartialErrors
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups: HTTP.Interface {}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/adGroups"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Create.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/delete/adGroups"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.DeleteHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Delete.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/adGroups"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Query.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/adGroups"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Update.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups {
    public enum Request {}
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: [Amazon.Ads.Sponsored.Products.Global.AdGroupCreate]

        public init(adGroups: [Amazon.Ads.Sponsored.Products.Global.AdGroupCreate]) {
            self.adGroups = adGroups
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("adGroupIds")
        public var adGroupIds: [String]

        public init(adGroupIds: [String]) {
            self.adGroupIds = adGroupIds
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupAdProductFilter
        @Named("campaignIdFilter")
        public var campaignIdFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupCampaignIdFilter?
        @Named("marketplaceScopeFilter")
        public var marketplaceScopeFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupMarketplaceScopeFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nameFilter")
        public var nameFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupNameFilter?
        @Named("nextToken")
        public var nextToken: String?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupStateFilter?

        public init(
            adProductFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupAdProductFilter,
            campaignIdFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupCampaignIdFilter? = nil,
            marketplaceScopeFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupMarketplaceScopeFilter? = nil,
            maxResults: Int32? = nil,
            nameFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupNameFilter? = nil,
            nextToken: String? = nil,
            stateFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupStateFilter? = nil
        ) {
            self.adProductFilter = adProductFilter
            self.campaignIdFilter = campaignIdFilter
            self.marketplaceScopeFilter = marketplaceScopeFilter
            self.maxResults = maxResults
            self.nameFilter = nameFilter
            self.nextToken = nextToken
            self.stateFilter = stateFilter
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: [Amazon.Ads.Sponsored.Products.Global.AdGroupUpdate]

        public init(adGroups: [Amazon.Ads.Sponsored.Products.Global.AdGroupUpdate]) {
            self.adGroups = adGroups
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.DeleteHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

public import Amazon_Ads_Sponsored_Products_Types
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

extension AmazonAdsSponsoredProductsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ads: Ads.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredProductsContracts.API.Ads.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredProductsContracts.API.Ads.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdMultiStatusResponse
            func delete(
                _ headers: AmazonAdsSponsoredProductsContracts.API.Ads.Request.DeleteHeaders,
                _ request: AmazonAdsSponsoredProductsContracts.API.Ads.Request.Delete
            ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdMultiStatusResponse
            func query(
                _ headers: AmazonAdsSponsoredProductsContracts.API.Ads.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredProductsContracts.API.Ads.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdSuccessResponse
            func update(
                _ headers: AmazonAdsSponsoredProductsContracts.API.Ads.Request.UpdateHeaders,
                _ request: AmazonAdsSponsoredProductsContracts.API.Ads.Request.Update
            ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdMultiStatusResponse
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads: HTTP.Interface {}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/ads"
        HTTP.Header.record(AmazonAdsSponsoredProductsContracts.API.Ads.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsContracts.API.Ads.Request.Create.self)
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/delete/ads"
        HTTP.Header.record(AmazonAdsSponsoredProductsContracts.API.Ads.Request.DeleteHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsContracts.API.Ads.Request.Delete.self)
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/ads"
        HTTP.Header.record(AmazonAdsSponsoredProductsContracts.API.Ads.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsContracts.API.Ads.Request.Query.self)
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/ads"
        HTTP.Header.record(AmazonAdsSponsoredProductsContracts.API.Ads.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsContracts.API.Ads.Request.Update.self)
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads {
    public enum Request {}
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ads: [Amazon.Ads.Sponsored.Products.AdCreate]

        public init(ads: [Amazon.Ads.Sponsored.Products.AdCreate]) {
            self.ads = ads
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("adIds")
        public var adIds: [String]

        public init(adIds: [String]) {
            self.adIds = adIds
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.Sponsored.Products.AdAdProductFilter
        @Named("adGroupIdFilter")
        public var adGroupIdFilter: Amazon.Ads.Sponsored.Products.AdAdGroupIdFilter?
        @Named("adIdFilter")
        public var adIdFilter: Amazon.Ads.Sponsored.Products.AdAdIdFilter?
        @Named("campaignIdFilter")
        public var campaignIdFilter: Amazon.Ads.Sponsored.Products.AdCampaignIdFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.Sponsored.Products.AdStateFilter?

        public init(
            adProductFilter: Amazon.Ads.Sponsored.Products.AdAdProductFilter,
            adGroupIdFilter: Amazon.Ads.Sponsored.Products.AdAdGroupIdFilter? = nil,
            adIdFilter: Amazon.Ads.Sponsored.Products.AdAdIdFilter? = nil,
            campaignIdFilter: Amazon.Ads.Sponsored.Products.AdCampaignIdFilter? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil,
            stateFilter: Amazon.Ads.Sponsored.Products.AdStateFilter? = nil
        ) {
            self.adProductFilter = adProductFilter
            self.adGroupIdFilter = adGroupIdFilter
            self.adIdFilter = adIdFilter
            self.campaignIdFilter = campaignIdFilter
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.stateFilter = stateFilter
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ads: [Amazon.Ads.Sponsored.Products.AdUpdate]

        public init(ads: [Amazon.Ads.Sponsored.Products.AdUpdate]) {
            self.ads = ads
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String?
        @Named("Amazon-Advertising-API-Scope")
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request.DeleteHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String?
        @Named("Amazon-Advertising-API-Scope")
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String?
        @Named("Amazon-Advertising-API-Scope")
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsContracts.API.Ads.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String?
        @Named("Amazon-Advertising-API-Scope")
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

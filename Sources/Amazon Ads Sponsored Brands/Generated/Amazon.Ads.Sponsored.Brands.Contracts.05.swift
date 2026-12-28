public import Amazon_Ads_Sponsored_Brands_Types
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

extension AmazonAdsSponsoredBrandsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AdvertisingDeals: AdvertisingDeals.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealMultiStatusResponse
            func delete(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.DeleteHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Delete
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealMultiStatusResponse
            func query(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealSuccessResponse
            func update(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.UpdateHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Update
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealMultiStatusResponse
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals: HTTP.Interface {}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/advertisingDeals/sb"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Create.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/delete/advertisingDeals/sb"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.DeleteHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Delete.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/advertisingDeals/sb"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Query.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/advertisingDeals/sb"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Update.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals {
    public enum Request {}
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDeals")
        public var advertisingDeals: [Amazon.Ads.Sponsored.Brands.AdvertisingDealCreate]?

        public init(advertisingDeals: [Amazon.Ads.Sponsored.Brands.AdvertisingDealCreate]? = nil) {
            self.advertisingDeals = advertisingDeals
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDealIds")
        public var advertisingDealIds: [String]?

        public init(advertisingDealIds: [String]? = nil) {
            self.advertisingDealIds = advertisingDealIds
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDealIdFilter")
        public var advertisingDealIdFilter: Amazon.Ads.Sponsored.Brands.AdvertisingDealAdvertisingDealIdFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nameFilter")
        public var nameFilter: Amazon.Ads.Sponsored.Brands.AdvertisingDealNameFilter?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            advertisingDealIdFilter: Amazon.Ads.Sponsored.Brands.AdvertisingDealAdvertisingDealIdFilter? = nil,
            maxResults: Int32? = nil,
            nameFilter: Amazon.Ads.Sponsored.Brands.AdvertisingDealNameFilter? = nil,
            nextToken: String? = nil
        ) {
            self.advertisingDealIdFilter = advertisingDealIdFilter
            self.maxResults = maxResults
            self.nameFilter = nameFilter
            self.nextToken = nextToken
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDeals")
        public var advertisingDeals: [Amazon.Ads.Sponsored.Brands.AdvertisingDealUpdate]?

        public init(advertisingDeals: [Amazon.Ads.Sponsored.Brands.AdvertisingDealUpdate]? = nil) {
            self.advertisingDeals = advertisingDeals
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.CreateHeaders {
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

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.DeleteHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.DeleteHeaders {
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

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.QueryHeaders {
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

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.UpdateHeaders {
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

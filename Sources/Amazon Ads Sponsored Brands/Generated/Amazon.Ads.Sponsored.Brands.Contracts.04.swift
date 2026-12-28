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
    public struct AdvertisingDealTargets: AdvertisingDealTargets.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetMultiStatusResponse
            func delete(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.DeleteHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.Delete
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetMultiStatusResponse
            func query(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetSuccessResponse
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets: HTTP.Interface {}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/advertisingDealTargets/sb"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.Create.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/delete/advertisingDealTargets/sb"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.DeleteHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.Delete.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/advertisingDealTargets/sb"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.Query.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets {
    public enum Request {}
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDealTargets")
        public var advertisingDealTargets: [Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetCreate]?

        public init(advertisingDealTargets: [Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetCreate]? = nil) {
            self.advertisingDealTargets = advertisingDealTargets
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDealTargetIds")
        public var advertisingDealTargetIds: [String]?

        public init(advertisingDealTargetIds: [String]? = nil) {
            self.advertisingDealTargetIds = advertisingDealTargetIds
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDealIdFilter")
        public var advertisingDealIdFilter: Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetAdvertisingDealIdFilter
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(advertisingDealIdFilter: Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetAdvertisingDealIdFilter, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.advertisingDealIdFilter = advertisingDealIdFilter
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.CreateHeaders {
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

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.DeleteHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.DeleteHeaders {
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

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.QueryHeaders {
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

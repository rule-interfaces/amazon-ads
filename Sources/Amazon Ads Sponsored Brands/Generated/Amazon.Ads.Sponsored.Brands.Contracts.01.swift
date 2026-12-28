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
    public struct AdExtensions: AdExtensions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdExtensionMultiStatusResponse
            func query(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdExtensionSuccessResponse
            func update(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.UpdateHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.Update
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdExtensionMultiStatusResponse
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions: HTTP.Interface {}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/adExtensions"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.Create.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/adExtensions"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.Query.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/adExtensions"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.Update.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions {
    public enum Request {}
}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("adExtensions")
        public var adExtensions: [Amazon.Ads.Sponsored.Brands.AdExtensionCreate]

        public init(adExtensions: [Amazon.Ads.Sponsored.Brands.AdExtensionCreate]) {
            self.adExtensions = adExtensions
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adExtensionIdFilter")
        public var adExtensionIdFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdExtensionIdFilter?
        @Named("adExtensionStatusFilter")
        public var adExtensionStatusFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdExtensionStatusFilter?
        @Named("adExtensionTypeFilter")
        public var adExtensionTypeFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdExtensionTypeFilter?
        @Named("adGroupIdFilter")
        public var adGroupIdFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdGroupIdFilter?
        @Named("adIdFilter")
        public var adIdFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdIdFilter?
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdProductFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.Sponsored.Brands.AdExtensionStateFilter?

        public init(
            adExtensionIdFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdExtensionIdFilter? = nil,
            adExtensionStatusFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdExtensionStatusFilter? = nil,
            adExtensionTypeFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdExtensionTypeFilter? = nil,
            adGroupIdFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdGroupIdFilter? = nil,
            adIdFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdIdFilter? = nil,
            adProductFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdProductFilter? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil,
            stateFilter: Amazon.Ads.Sponsored.Brands.AdExtensionStateFilter? = nil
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

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("adExtensions")
        public var adExtensions: [Amazon.Ads.Sponsored.Brands.AdExtensionUpdate]

        public init(adExtensions: [Amazon.Ads.Sponsored.Brands.AdExtensionUpdate]) {
            self.adExtensions = adExtensions
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.CreateHeaders {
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

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.QueryHeaders {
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

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.UpdateHeaders {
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

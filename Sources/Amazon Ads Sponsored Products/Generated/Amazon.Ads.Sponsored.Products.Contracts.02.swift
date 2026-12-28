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
    public struct AdGroups: AdGroups.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdGroupMultiStatusResponse
            func delete(
                _ headers: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.DeleteHeaders,
                _ request: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Delete
            ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdGroupMultiStatusResponse
            func query(
                _ headers: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdGroupSuccessResponse
            func update(
                _ headers: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.UpdateHeaders,
                _ request: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Update
            ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdGroupMultiStatusResponse
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups: HTTP.Interface {}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/adGroups"
        HTTP.Header.record(AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Create.self)
    }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/delete/adGroups"
        HTTP.Header.record(AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.DeleteHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Delete.self)
    }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/adGroups"
        HTTP.Header.record(AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Query.self)
    }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/adGroups"
        HTTP.Header.record(AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Update.self)
    }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups {
    public enum Request {}
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: [Amazon.Ads.Sponsored.Products.AdGroupCreate]

        public init(adGroups: [Amazon.Ads.Sponsored.Products.AdGroupCreate]) {
            self.adGroups = adGroups
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("adGroupIds")
        public var adGroupIds: [String]

        public init(adGroupIds: [String]) {
            self.adGroupIds = adGroupIds
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.Sponsored.Products.AdGroupAdProductFilter
        @Named("adGroupIdFilter")
        public var adGroupIdFilter: Amazon.Ads.Sponsored.Products.AdGroupAdGroupIdFilter?
        @Named("campaignIdFilter")
        public var campaignIdFilter: Amazon.Ads.Sponsored.Products.AdGroupCampaignIdFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nameFilter")
        public var nameFilter: Amazon.Ads.Sponsored.Products.AdGroupNameFilter?
        @Named("nextToken")
        public var nextToken: String?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.Sponsored.Products.AdGroupStateFilter?

        public init(
            adProductFilter: Amazon.Ads.Sponsored.Products.AdGroupAdProductFilter,
            adGroupIdFilter: Amazon.Ads.Sponsored.Products.AdGroupAdGroupIdFilter? = nil,
            campaignIdFilter: Amazon.Ads.Sponsored.Products.AdGroupCampaignIdFilter? = nil,
            maxResults: Int32? = nil,
            nameFilter: Amazon.Ads.Sponsored.Products.AdGroupNameFilter? = nil,
            nextToken: String? = nil,
            stateFilter: Amazon.Ads.Sponsored.Products.AdGroupStateFilter? = nil
        ) {
            self.adProductFilter = adProductFilter
            self.adGroupIdFilter = adGroupIdFilter
            self.campaignIdFilter = campaignIdFilter
            self.maxResults = maxResults
            self.nameFilter = nameFilter
            self.nextToken = nextToken
            self.stateFilter = stateFilter
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: [Amazon.Ads.Sponsored.Products.AdGroupUpdate]

        public init(adGroups: [Amazon.Ads.Sponsored.Products.AdGroupUpdate]) {
            self.adGroups = adGroups
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.CreateHeaders {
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

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.DeleteHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.DeleteHeaders {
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

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.QueryHeaders {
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

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.UpdateHeaders {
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

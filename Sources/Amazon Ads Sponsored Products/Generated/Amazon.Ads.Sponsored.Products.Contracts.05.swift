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
    public struct Targets: Targets.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredProductsContracts.API.Targets.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredProductsContracts.API.Targets.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.TargetMultiStatusResponse
            func delete(
                _ headers: AmazonAdsSponsoredProductsContracts.API.Targets.Request.DeleteHeaders,
                _ request: AmazonAdsSponsoredProductsContracts.API.Targets.Request.Delete
            ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.TargetMultiStatusResponse
            func query(
                _ headers: AmazonAdsSponsoredProductsContracts.API.Targets.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredProductsContracts.API.Targets.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.TargetSuccessResponse
            func update(
                _ headers: AmazonAdsSponsoredProductsContracts.API.Targets.Request.UpdateHeaders,
                _ request: AmazonAdsSponsoredProductsContracts.API.Targets.Request.Update
            ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.TargetMultiStatusResponse
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets: HTTP.Interface {}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/targets"
        HTTP.Header.record(AmazonAdsSponsoredProductsContracts.API.Targets.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsContracts.API.Targets.Request.Create.self)
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/delete/targets"
        HTTP.Header.record(AmazonAdsSponsoredProductsContracts.API.Targets.Request.DeleteHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsContracts.API.Targets.Request.Delete.self)
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/targets"
        HTTP.Header.record(AmazonAdsSponsoredProductsContracts.API.Targets.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsContracts.API.Targets.Request.Query.self)
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/targets"
        HTTP.Header.record(AmazonAdsSponsoredProductsContracts.API.Targets.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsContracts.API.Targets.Request.Update.self)
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets {
    public enum Request {}
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var targets: [Amazon.Ads.Sponsored.Products.TargetCreate]

        public init(targets: [Amazon.Ads.Sponsored.Products.TargetCreate]) {
            self.targets = targets
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("targetIds")
        public var targetIds: [String]

        public init(targetIds: [String]) {
            self.targetIds = targetIds
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.Sponsored.Products.TargetAdProductFilter
        @Named("adGroupIdFilter")
        public var adGroupIdFilter: Amazon.Ads.Sponsored.Products.TargetAdGroupIdFilter?
        @Named("campaignIdFilter")
        public var campaignIdFilter: Amazon.Ads.Sponsored.Products.TargetCampaignIdFilter?
        @Named("keywordFilter")
        public var keywordFilter: Amazon.Ads.Sponsored.Products.TargetKeywordFilter?
        @Named("matchTypeFilter")
        public var matchTypeFilter: Amazon.Ads.Sponsored.Products.TargetMatchTypeFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("negativeFilter")
        public var negativeFilter: Amazon.Ads.Sponsored.Products.TargetNegativeFilter?
        @Named("nextToken")
        public var nextToken: String?
        @Named("productIdFilter")
        public var productIdFilter: Amazon.Ads.Sponsored.Products.TargetProductIdFilter?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.Sponsored.Products.TargetStateFilter?
        @Named("targetIdFilter")
        public var targetIdFilter: Amazon.Ads.Sponsored.Products.TargetTargetIdFilter?
        @Named("targetTypeFilter")
        public var targetTypeFilter: Amazon.Ads.Sponsored.Products.TargetTargetTypeFilter?

        public init(
            adProductFilter: Amazon.Ads.Sponsored.Products.TargetAdProductFilter,
            adGroupIdFilter: Amazon.Ads.Sponsored.Products.TargetAdGroupIdFilter? = nil,
            campaignIdFilter: Amazon.Ads.Sponsored.Products.TargetCampaignIdFilter? = nil,
            keywordFilter: Amazon.Ads.Sponsored.Products.TargetKeywordFilter? = nil,
            matchTypeFilter: Amazon.Ads.Sponsored.Products.TargetMatchTypeFilter? = nil,
            maxResults: Int32? = nil,
            negativeFilter: Amazon.Ads.Sponsored.Products.TargetNegativeFilter? = nil,
            nextToken: String? = nil,
            productIdFilter: Amazon.Ads.Sponsored.Products.TargetProductIdFilter? = nil,
            stateFilter: Amazon.Ads.Sponsored.Products.TargetStateFilter? = nil,
            targetIdFilter: Amazon.Ads.Sponsored.Products.TargetTargetIdFilter? = nil,
            targetTypeFilter: Amazon.Ads.Sponsored.Products.TargetTargetTypeFilter? = nil
        ) {
            self.adProductFilter = adProductFilter
            self.adGroupIdFilter = adGroupIdFilter
            self.campaignIdFilter = campaignIdFilter
            self.keywordFilter = keywordFilter
            self.matchTypeFilter = matchTypeFilter
            self.maxResults = maxResults
            self.negativeFilter = negativeFilter
            self.nextToken = nextToken
            self.productIdFilter = productIdFilter
            self.stateFilter = stateFilter
            self.targetIdFilter = targetIdFilter
            self.targetTypeFilter = targetTypeFilter
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var targets: [Amazon.Ads.Sponsored.Products.TargetUpdate]

        public init(targets: [Amazon.Ads.Sponsored.Products.TargetUpdate]) {
            self.targets = targets
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request.CreateHeaders {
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

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request.DeleteHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request.DeleteHeaders {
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

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request.QueryHeaders {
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

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsContracts.API.Targets.Request.UpdateHeaders {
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

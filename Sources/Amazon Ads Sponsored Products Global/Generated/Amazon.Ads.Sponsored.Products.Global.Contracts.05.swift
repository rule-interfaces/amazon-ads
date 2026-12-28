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
    public struct Targets: Targets.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.TargetMultiStatusResponseWithPartialErrors
            func delete(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.DeleteHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Delete
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.TargetMultiStatusResponseWithPartialErrors
            func query(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.TargetSuccessResponse
            func update(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.UpdateHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Update
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.TargetMultiStatusResponseWithPartialErrors
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets: HTTP.Interface {}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/targets"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Create.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/delete/targets"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.DeleteHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Delete.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/targets"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Query.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/targets"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Update.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets {
    public enum Request {}
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var targets: [Amazon.Ads.Sponsored.Products.Global.TargetCreate]

        public init(targets: [Amazon.Ads.Sponsored.Products.Global.TargetCreate]) {
            self.targets = targets
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("targetIds")
        public var targetIds: [String]

        public init(targetIds: [String]) {
            self.targetIds = targetIds
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.Sponsored.Products.Global.TargetAdProductFilter
        @Named("adGroupIdFilter")
        public var adGroupIdFilter: Amazon.Ads.Sponsored.Products.Global.TargetAdGroupIdFilter?
        @Named("campaignIdFilter")
        public var campaignIdFilter: Amazon.Ads.Sponsored.Products.Global.TargetCampaignIdFilter?
        @Named("marketplaceScopeFilter")
        public var marketplaceScopeFilter: Amazon.Ads.Sponsored.Products.Global.TargetMarketplaceScopeFilter?
        @Named("matchTypeFilter")
        public var matchTypeFilter: Amazon.Ads.Sponsored.Products.Global.TargetMatchTypeFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("negativeFilter")
        public var negativeFilter: Amazon.Ads.Sponsored.Products.Global.TargetNegativeFilter?
        @Named("nextToken")
        public var nextToken: String?
        @Named("productIdFilter")
        public var productIdFilter: Amazon.Ads.Sponsored.Products.Global.TargetProductIdFilter?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.Sponsored.Products.Global.TargetStateFilter?
        @Named("targetIdFilter")
        public var targetIdFilter: Amazon.Ads.Sponsored.Products.Global.TargetTargetIdFilter?
        @Named("targetTypeFilter")
        public var targetTypeFilter: Amazon.Ads.Sponsored.Products.Global.TargetTargetTypeFilter?

        public init(
            adProductFilter: Amazon.Ads.Sponsored.Products.Global.TargetAdProductFilter,
            adGroupIdFilter: Amazon.Ads.Sponsored.Products.Global.TargetAdGroupIdFilter? = nil,
            campaignIdFilter: Amazon.Ads.Sponsored.Products.Global.TargetCampaignIdFilter? = nil,
            marketplaceScopeFilter: Amazon.Ads.Sponsored.Products.Global.TargetMarketplaceScopeFilter? = nil,
            matchTypeFilter: Amazon.Ads.Sponsored.Products.Global.TargetMatchTypeFilter? = nil,
            maxResults: Int32? = nil,
            negativeFilter: Amazon.Ads.Sponsored.Products.Global.TargetNegativeFilter? = nil,
            nextToken: String? = nil,
            productIdFilter: Amazon.Ads.Sponsored.Products.Global.TargetProductIdFilter? = nil,
            stateFilter: Amazon.Ads.Sponsored.Products.Global.TargetStateFilter? = nil,
            targetIdFilter: Amazon.Ads.Sponsored.Products.Global.TargetTargetIdFilter? = nil,
            targetTypeFilter: Amazon.Ads.Sponsored.Products.Global.TargetTargetTypeFilter? = nil
        ) {
            self.adProductFilter = adProductFilter
            self.adGroupIdFilter = adGroupIdFilter
            self.campaignIdFilter = campaignIdFilter
            self.marketplaceScopeFilter = marketplaceScopeFilter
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

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var targets: [Amazon.Ads.Sponsored.Products.Global.TargetUpdate]

        public init(targets: [Amazon.Ads.Sponsored.Products.Global.TargetUpdate]) {
            self.targets = targets
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.DeleteHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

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
    public struct Campaigns: Campaigns.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.CampaignMultiStatusResponseWithPartialErrors
            func delete(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.DeleteHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Delete
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.CampaignMultiStatusResponseWithPartialErrors
            func query(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.CampaignSuccessResponse
            func update(
                _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.UpdateHeaders,
                _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Update
            ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.CampaignMultiStatusResponseWithPartialErrors
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns: HTTP.Interface {}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/campaigns"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Create.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/delete/campaigns"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.DeleteHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Delete.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/campaigns"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Query.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/campaigns"
        HTTP.Header.record(AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Update.self)
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns {
    public enum Request {}
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var campaigns: [Amazon.Ads.Sponsored.Products.Global.CampaignCreate]

        public init(campaigns: [Amazon.Ads.Sponsored.Products.Global.CampaignCreate]) {
            self.campaigns = campaigns
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("campaignIds")
        public var campaignIds: [String]

        public init(campaignIds: [String]) {
            self.campaignIds = campaignIds
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.Sponsored.Products.Global.CampaignAdProductFilter
        @Named("campaignIdFilter")
        public var campaignIdFilter: Amazon.Ads.Sponsored.Products.Global.CampaignCampaignIdFilter?
        @Named("marketplaceScopeFilter")
        public var marketplaceScopeFilter: Amazon.Ads.Sponsored.Products.Global.CampaignMarketplaceScopeFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nameFilter")
        public var nameFilter: Amazon.Ads.Sponsored.Products.Global.CampaignNameFilter?
        @Named("nextToken")
        public var nextToken: String?
        @Named("portfolioIdFilter")
        public var portfolioIdFilter: Amazon.Ads.Sponsored.Products.Global.CampaignPortfolioIdFilter?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.Sponsored.Products.Global.CampaignStateFilter?

        public init(
            adProductFilter: Amazon.Ads.Sponsored.Products.Global.CampaignAdProductFilter,
            campaignIdFilter: Amazon.Ads.Sponsored.Products.Global.CampaignCampaignIdFilter? = nil,
            marketplaceScopeFilter: Amazon.Ads.Sponsored.Products.Global.CampaignMarketplaceScopeFilter? = nil,
            maxResults: Int32? = nil,
            nameFilter: Amazon.Ads.Sponsored.Products.Global.CampaignNameFilter? = nil,
            nextToken: String? = nil,
            portfolioIdFilter: Amazon.Ads.Sponsored.Products.Global.CampaignPortfolioIdFilter? = nil,
            stateFilter: Amazon.Ads.Sponsored.Products.Global.CampaignStateFilter? = nil
        ) {
            self.adProductFilter = adProductFilter
            self.campaignIdFilter = campaignIdFilter
            self.marketplaceScopeFilter = marketplaceScopeFilter
            self.maxResults = maxResults
            self.nameFilter = nameFilter
            self.nextToken = nextToken
            self.portfolioIdFilter = portfolioIdFilter
            self.stateFilter = stateFilter
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var campaigns: [Amazon.Ads.Sponsored.Products.Global.CampaignUpdate]

        public init(campaigns: [Amazon.Ads.Sponsored.Products.Global.CampaignUpdate]) {
            self.campaigns = campaigns
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.DeleteHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

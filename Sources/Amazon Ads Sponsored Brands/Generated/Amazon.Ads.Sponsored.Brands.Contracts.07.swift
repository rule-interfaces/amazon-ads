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
    public struct Campaigns: Campaigns.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.CampaignMultiStatusResponse
            func delete(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.DeleteHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Delete
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.CampaignMultiStatusResponse
            func query(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.CampaignSuccessResponse
            func update(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.UpdateHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Update
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.CampaignMultiStatusResponse
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns: HTTP.Interface {}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/campaigns"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Create.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/delete/campaigns"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.DeleteHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Delete.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/campaigns"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Query.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/campaigns"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Update.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns {
    public enum Request {}
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var campaigns: [Amazon.Ads.Sponsored.Brands.CampaignCreate]

        public init(campaigns: [Amazon.Ads.Sponsored.Brands.CampaignCreate]) {
            self.campaigns = campaigns
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("campaignIds")
        public var campaignIds: [String]

        public init(campaignIds: [String]) {
            self.campaignIds = campaignIds
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.Sponsored.Brands.CampaignAdProductFilter
        @Named("campaignIdFilter")
        public var campaignIdFilter: Amazon.Ads.Sponsored.Brands.CampaignCampaignIdFilter?
        @Named("goalFilter")
        public var goalFilter: Amazon.Ads.Sponsored.Brands.CampaignGoalFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nameFilter")
        public var nameFilter: Amazon.Ads.Sponsored.Brands.CampaignNameFilter?
        @Named("nextToken")
        public var nextToken: String?
        @Named("portfolioIdFilter")
        public var portfolioIdFilter: Amazon.Ads.Sponsored.Brands.CampaignPortfolioIdFilter?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.Sponsored.Brands.CampaignStateFilter?

        public init(
            adProductFilter: Amazon.Ads.Sponsored.Brands.CampaignAdProductFilter,
            campaignIdFilter: Amazon.Ads.Sponsored.Brands.CampaignCampaignIdFilter? = nil,
            goalFilter: Amazon.Ads.Sponsored.Brands.CampaignGoalFilter? = nil,
            maxResults: Int32? = nil,
            nameFilter: Amazon.Ads.Sponsored.Brands.CampaignNameFilter? = nil,
            nextToken: String? = nil,
            portfolioIdFilter: Amazon.Ads.Sponsored.Brands.CampaignPortfolioIdFilter? = nil,
            stateFilter: Amazon.Ads.Sponsored.Brands.CampaignStateFilter? = nil
        ) {
            self.adProductFilter = adProductFilter
            self.campaignIdFilter = campaignIdFilter
            self.goalFilter = goalFilter
            self.maxResults = maxResults
            self.nameFilter = nameFilter
            self.nextToken = nextToken
            self.portfolioIdFilter = portfolioIdFilter
            self.stateFilter = stateFilter
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var campaigns: [Amazon.Ads.Sponsored.Brands.CampaignUpdate]

        public init(campaigns: [Amazon.Ads.Sponsored.Brands.CampaignUpdate]) {
            self.campaigns = campaigns
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.CreateHeaders {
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

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.DeleteHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.DeleteHeaders {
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

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.QueryHeaders {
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

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.UpdateHeaders {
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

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
    public struct Targets: Targets.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.TargetMultiStatusResponse
            func delete(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.DeleteHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Delete
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.TargetMultiStatusResponse
            func query(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.TargetSuccessResponse
            func update(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.UpdateHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Update
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.TargetMultiStatusResponse
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets: HTTP.Interface {}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/targets"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.Targets.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Create.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/delete/targets"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.Targets.Request.DeleteHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Delete.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/targets"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.Targets.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Query.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/update/targets"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.Targets.Request.UpdateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Update.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets {
    public enum Request {}
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var targets: [Amazon.Ads.Sponsored.Brands.TargetCreate]

        public init(targets: [Amazon.Ads.Sponsored.Brands.TargetCreate]) {
            self.targets = targets
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("targetIds")
        public var targetIds: [String]

        public init(targetIds: [String]) {
            self.targetIds = targetIds
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("adProductFilter")
        public var adProductFilter: Amazon.Ads.Sponsored.Brands.TargetAdProductFilter
        @Named("adGroupIdFilter")
        public var adGroupIdFilter: Amazon.Ads.Sponsored.Brands.TargetAdGroupIdFilter?
        @Named("campaignIdFilter")
        public var campaignIdFilter: Amazon.Ads.Sponsored.Brands.TargetCampaignIdFilter?
        @Named("keywordFilter")
        public var keywordFilter: Amazon.Ads.Sponsored.Brands.TargetKeywordFilter?
        @Named("matchTypeFilter")
        public var matchTypeFilter: Amazon.Ads.Sponsored.Brands.TargetMatchTypeFilter?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nativeLanguageLocaleFilter")
        public var nativeLanguageLocaleFilter: Amazon.Ads.Sponsored.Brands.TargetLanguageLocaleFilter?
        @Named("negativeFilter")
        public var negativeFilter: Amazon.Ads.Sponsored.Brands.TargetNegativeFilter?
        @Named("nextToken")
        public var nextToken: String?
        @Named("stateFilter")
        public var stateFilter: Amazon.Ads.Sponsored.Brands.TargetStateFilter?
        @Named("targetIdFilter")
        public var targetIdFilter: Amazon.Ads.Sponsored.Brands.TargetTargetIdFilter?
        @Named("targetTypeFilter")
        public var targetTypeFilter: Amazon.Ads.Sponsored.Brands.TargetTargetTypeFilter?

        public init(
            adProductFilter: Amazon.Ads.Sponsored.Brands.TargetAdProductFilter,
            adGroupIdFilter: Amazon.Ads.Sponsored.Brands.TargetAdGroupIdFilter? = nil,
            campaignIdFilter: Amazon.Ads.Sponsored.Brands.TargetCampaignIdFilter? = nil,
            keywordFilter: Amazon.Ads.Sponsored.Brands.TargetKeywordFilter? = nil,
            matchTypeFilter: Amazon.Ads.Sponsored.Brands.TargetMatchTypeFilter? = nil,
            maxResults: Int32? = nil,
            nativeLanguageLocaleFilter: Amazon.Ads.Sponsored.Brands.TargetLanguageLocaleFilter? = nil,
            negativeFilter: Amazon.Ads.Sponsored.Brands.TargetNegativeFilter? = nil,
            nextToken: String? = nil,
            stateFilter: Amazon.Ads.Sponsored.Brands.TargetStateFilter? = nil,
            targetIdFilter: Amazon.Ads.Sponsored.Brands.TargetTargetIdFilter? = nil,
            targetTypeFilter: Amazon.Ads.Sponsored.Brands.TargetTargetTypeFilter? = nil
        ) {
            self.adProductFilter = adProductFilter
            self.adGroupIdFilter = adGroupIdFilter
            self.campaignIdFilter = campaignIdFilter
            self.keywordFilter = keywordFilter
            self.matchTypeFilter = matchTypeFilter
            self.maxResults = maxResults
            self.nativeLanguageLocaleFilter = nativeLanguageLocaleFilter
            self.negativeFilter = negativeFilter
            self.nextToken = nextToken
            self.stateFilter = stateFilter
            self.targetIdFilter = targetIdFilter
            self.targetTypeFilter = targetTypeFilter
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var targets: [Amazon.Ads.Sponsored.Brands.TargetUpdate]

        public init(targets: [Amazon.Ads.Sponsored.Brands.TargetUpdate]) {
            self.targets = targets
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request.CreateHeaders {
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

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request.DeleteHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request.DeleteHeaders {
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

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request.QueryHeaders {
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

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request.UpdateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.Targets.Request.UpdateHeaders {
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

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
    public struct RecommendationTypes: RecommendationTypes.Interface, Sendable {
        public protocol Interface {
            func query(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes.Request.QueryHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes.Request.Query
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.RecommendationTypeSuccessResponse
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes: HTTP.Interface {}

extension AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/query/recommendationTypes/sb"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes.Request.QueryHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes.Request.Query.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes {
    public enum Request {}
}

extension AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(maxResults: Int32? = nil, nextToken: String? = nil) {
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes.Request.QueryHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes.Request.QueryHeaders {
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

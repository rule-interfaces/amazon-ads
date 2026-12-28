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
    public struct BrandedKeywordsPricings: BrandedKeywordsPricings.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.BrandedKeywordsPricingMultiStatusResponse
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings: HTTP.Interface {}

extension AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/brandedKeywordsPricings/sb"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Request.Create.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings {
    public enum Request {}
}

extension AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("brandedKeywordsPricings")
        public var brandedKeywordsPricings: [Amazon.Ads.Sponsored.Brands.BrandedKeywordsPricingCreate]?

        public init(brandedKeywordsPricings: [Amazon.Ads.Sponsored.Brands.BrandedKeywordsPricingCreate]? = nil) {
            self.brandedKeywordsPricings = brandedKeywordsPricings
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Request.CreateHeaders {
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

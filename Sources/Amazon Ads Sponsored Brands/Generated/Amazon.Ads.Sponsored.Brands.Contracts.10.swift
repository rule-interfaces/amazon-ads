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
    public struct ReservedTargetPricings: ReservedTargetPricings.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.ReservedTargetPricingMultiStatusResponse
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings: HTTP.Interface {}

extension AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/reservedTargetPricings/sb"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings.Request.Create.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings {
    public enum Request {}
}

extension AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("reservedTargetPricings")
        public var reservedTargetPricings: [Amazon.Ads.Sponsored.Brands.ReservedTargetPricingCreate]

        public init(reservedTargetPricings: [Amazon.Ads.Sponsored.Brands.ReservedTargetPricingCreate]) {
            self.reservedTargetPricings = reservedTargetPricings
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings.Request.CreateHeaders {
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

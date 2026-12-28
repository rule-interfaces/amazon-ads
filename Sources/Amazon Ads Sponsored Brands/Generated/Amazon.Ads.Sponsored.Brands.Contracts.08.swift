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
    public struct KeywordReservationValidations: KeywordReservationValidations.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations.Request.CreateHeaders,
                _ request: AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations.Request.Create
            ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.KeywordReservationValidationMultiStatusResponse
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations: HTTP.Interface {}

extension AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/keywordReservationValidations/sb"
        HTTP.Header.record(AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations.Request.Create.self)
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations {
    public enum Request {}
}

extension AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var profile: String?

        public init(account: String? = nil, profile: String? = nil) {
            self.account = account
            self.profile = profile
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("keywordReservationValidations")
        public var keywordReservationValidations: [Amazon.Ads.Sponsored.Brands.KeywordReservationValidationCreate]?

        public init(keywordReservationValidations: [Amazon.Ads.Sponsored.Brands.KeywordReservationValidationCreate]? = nil) {
            self.keywordReservationValidations = keywordReservationValidations
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Advertising-API-Scope"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, profile: values.profile)
    }

    public var values: Values { .init(account: account, profile: profile) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations.Request.CreateHeaders {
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

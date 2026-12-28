public import Amazon_Ads_DSP_Types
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

extension AmazonAdsDSPContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GeoLocations: GeoLocations.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AmazonAdsDSPContracts.API.GeoLocations.Request.CreateHeaders,
                _ request: AmazonAdsDSPContracts.API.GeoLocations.Request.Create
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.GeoLocationMultiStatusResponse
        }
    }
}

extension AmazonAdsDSPContracts.API.GeoLocations: HTTP.Interface {}

extension AmazonAdsDSPContracts.API.GeoLocations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/create/geoLocations"
        HTTP.Header.record(AmazonAdsDSPContracts.API.GeoLocations.Request.CreateHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.GeoLocations.Request.Create.self)
    }
}

extension AmazonAdsDSPContracts.API.GeoLocations {
    public enum Request {}
}

extension AmazonAdsDSPContracts.API.GeoLocations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String?
        public var manager: String?

        public init(account: String? = nil, manager: String? = nil) {
            self.account = account
            self.manager = manager
        }
    }
}

extension AmazonAdsDSPContracts.API.GeoLocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("geoLocations")
        public var geoLocations: [Amazon.Ads.DSP.GeoLocationCreate]

        public init(geoLocations: [Amazon.Ads.DSP.GeoLocationCreate]) {
            self.geoLocations = geoLocations
        }
    }
}

extension AmazonAdsDSPContracts.API.GeoLocations.Request.CreateHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId", "Amazon-Ads-Manager-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account, manager: values.manager)
    }

    public var values: Values { .init(account: account, manager: manager) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.GeoLocations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String?
        @Named("Amazon-Ads-Manager-AccountId")
        public var manager: String?

        public init(account: String? = nil, manager: String? = nil) {
            self.account = account
            self.manager = manager
        }
    }
}

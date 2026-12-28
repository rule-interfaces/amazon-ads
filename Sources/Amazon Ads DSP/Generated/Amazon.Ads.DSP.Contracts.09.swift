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
    public struct CampaignForecasts: CampaignForecasts.Interface, Sendable {
        public protocol Interface {
            func retrieve(
                _ headers: AmazonAdsDSPContracts.API.CampaignForecasts.Request.RetrieveHeaders,
                _ request: AmazonAdsDSPContracts.API.CampaignForecasts.Request.Retrieve
            ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CampaignForecastMultiStatusResponse
        }
    }
}

extension AmazonAdsDSPContracts.API.CampaignForecasts: HTTP.Interface {}

extension AmazonAdsDSPContracts.API.CampaignForecasts.Retrieve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "adsApi/v1/retrieve/campaignForecasts/dsp"
        HTTP.Header.record(AmazonAdsDSPContracts.API.CampaignForecasts.Request.RetrieveHeaders.self)
        HTTP.Body.json(AmazonAdsDSPContracts.API.CampaignForecasts.Request.Retrieve.self)
    }
}

extension AmazonAdsDSPContracts.API.CampaignForecasts {
    public enum Request {}
}

extension AmazonAdsDSPContracts.API.CampaignForecasts.Request {
    public struct RetrieveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

extension AmazonAdsDSPContracts.API.CampaignForecasts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retrieve: Hashable, Sendable, JSON.Coded {
        @Named("campaignForecastDescriptions")
        public var campaignForecastDescriptions: [Amazon.Ads.DSP.CampaignForecastDescription]

        public init(campaignForecastDescriptions: [Amazon.Ads.DSP.CampaignForecastDescription]) {
            self.campaignForecastDescriptions = campaignForecastDescriptions
        }
    }
}

extension AmazonAdsDSPContracts.API.CampaignForecasts.Request.RetrieveHeaders {
    public static var names: [String] { ["Amazon-Ads-AccountId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(account: values.account)
    }

    public var values: Values { .init(account: account) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonAdsDSPContracts.API.CampaignForecasts.Request.RetrieveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Amazon-Ads-AccountId")
        public var account: String

        public init(account: String) {
            self.account = account
        }
    }
}

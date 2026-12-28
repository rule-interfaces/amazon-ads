import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum SpendDimension: Hashable, Sendable, JSON.Coded {
        indirect case advertiserAccountId(Amazon.Ads.DSP.SpendDimension.AdvertiserAccountId)
        indirect case campaignId(Amazon.Ads.DSP.SpendDimension.CampaignId)
        indirect case dealId(Amazon.Ads.DSP.SpendDimension.DealId)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.SpendDimension {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["advertiserAccountId"]) { return .advertiserAccountId(try Amazon.Ads.DSP.SpendDimension.AdvertiserAccountId.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["campaignId"]) { return .campaignId(try Amazon.Ads.DSP.SpendDimension.CampaignId.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["dealId"]) { return .dealId(try Amazon.Ads.DSP.SpendDimension.DealId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .advertiserAccountId(let value): try Amazon.Ads.DSP.SpendDimension.AdvertiserAccountId.coder.json(value)
                case .campaignId(let value): try Amazon.Ads.DSP.SpendDimension.CampaignId.coder.json(value)
                case .dealId(let value): try Amazon.Ads.DSP.SpendDimension.DealId.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.SpendDimension {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertiserAccountId: Hashable, Sendable, JSON.Coded {
        @Named("advertiserAccountId")
        public var advertiserAccountId: String

        public init(advertiserAccountId: String) {
            self.advertiserAccountId = advertiserAccountId
        }
    }
}

extension Amazon.Ads.DSP.SpendDimension {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignId: Hashable, Sendable, JSON.Coded {
        @Named("campaignId")
        public var campaignId: String

        public init(campaignId: String) {
            self.campaignId = campaignId
        }
    }
}

extension Amazon.Ads.DSP.SpendDimension {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DealId: Hashable, Sendable, JSON.Coded {
        @Named("dealId")
        public var dealId: String

        public init(dealId: String) {
            self.dealId = dealId
        }
    }
}

public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForecastCampaign: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public var adProduct: String?
        public var adomains: [String]?
        @Named("autoCreationSettings")
        public var autoCreationSettings: Amazon.Ads.DSP.AutoCreationSettings?
        @Named("brandId")
        public var brandId: String?
        public var budgets: [Amazon.Ads.DSP.Budget]?
        @Named("campaignId")
        public var campaignId: String?
        @Named("campaignPresetId")
        public var campaignPresetId: String?
        public var countries: [Amazon.Ads.DSP.ForecastCampaign.Countries]?
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("eligibleAutomatedTargetingTactics")
        public var eligibleAutomatedTargetingTactics: [Amazon.Ads.DSP.TacticKey]?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fees: [Amazon.Ads.DSP.CampaignFee]?
        public var flights: [Amazon.Ads.DSP.CampaignFlight]?
        public var frequencies: [Amazon.Ads.DSP.Frequency]?
        @Named("globalCampaignId")
        public var globalCampaignId: String?
        @Named("ineligibleAutomatedTargetingTactics")
        public var ineligibleAutomatedTargetingTactics: [Amazon.Ads.DSP.IneligibleAutomatedTargetingTactic]?
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("marketplaceConfigurations")
        public var marketplaceConfigurations: [JSON]?
        @Named("marketplaceScope")
        public var marketplaceScope: String?
        public var marketplaces: [Amazon.Ads.DSP.ForecastCampaign.Marketplaces]?
        public var name: String?
        public var optimizations: Amazon.Ads.DSP.CampaignOptimizations?
        @Named("portfolioId")
        public var portfolioId: String?
        @Named("productCategoryId")
        public var productCategoryId: String?
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String?
        @Named("skanAppId")
        public var skanAppId: String?
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Amazon.Ads.DSP.ForecastCampaign.State?
        public var status: Amazon.Ads.DSP.Status?
        public var tags: [Amazon.Ads.DSP.Tag]?
        @Named("targetedPGDealId")
        public var targetedPgDealId: String?
        @Named("targetsAmazonDeal")
        public var targetsAmazonDeal: Bool?

        @inline(never)
        public init(
            adProduct: String? = nil,
            adomains: [String]? = nil,
            autoCreationSettings: Amazon.Ads.DSP.AutoCreationSettings? = nil,
            brandId: String? = nil,
            budgets: [Amazon.Ads.DSP.Budget]? = nil,
            campaignId: String? = nil,
            campaignPresetId: String? = nil,
            countries: [Amazon.Ads.DSP.ForecastCampaign.Countries]? = nil,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eligibleAutomatedTargetingTactics: [Amazon.Ads.DSP.TacticKey]? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fees: [Amazon.Ads.DSP.CampaignFee]? = nil,
            flights: [Amazon.Ads.DSP.CampaignFlight]? = nil,
            frequencies: [Amazon.Ads.DSP.Frequency]? = nil,
            globalCampaignId: String? = nil,
            ineligibleAutomatedTargetingTactics: [Amazon.Ads.DSP.IneligibleAutomatedTargetingTactic]? = nil,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            marketplaceConfigurations: [JSON]? = nil,
            marketplaceScope: String? = nil,
            marketplaces: [Amazon.Ads.DSP.ForecastCampaign.Marketplaces]? = nil,
            name: String? = nil,
            optimizations: Amazon.Ads.DSP.CampaignOptimizations? = nil,
            portfolioId: String? = nil,
            productCategoryId: String? = nil,
            purchaseOrderNumber: String? = nil,
            skanAppId: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Amazon.Ads.DSP.ForecastCampaign.State? = nil,
            status: Amazon.Ads.DSP.Status? = nil,
            tags: [Amazon.Ads.DSP.Tag]? = nil,
            targetedPgDealId: String? = nil,
            targetsAmazonDeal: Bool? = nil
        ) {
            self.adProduct = adProduct
            self.adomains = adomains
            self.autoCreationSettings = autoCreationSettings
            self.brandId = brandId
            self.budgets = budgets
            self.campaignId = campaignId
            self.campaignPresetId = campaignPresetId
            self.countries = countries
            self.creationDateTime = creationDateTime
            self.eligibleAutomatedTargetingTactics = eligibleAutomatedTargetingTactics
            self.endDate = endDate
            self.endDateTime = endDateTime
            self.fees = fees
            self.flights = flights
            self.frequencies = frequencies
            self.globalCampaignId = globalCampaignId
            self.ineligibleAutomatedTargetingTactics = ineligibleAutomatedTargetingTactics
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.marketplaceConfigurations = marketplaceConfigurations
            self.marketplaceScope = marketplaceScope
            self.marketplaces = marketplaces
            self.name = name
            self.optimizations = optimizations
            self.portfolioId = portfolioId
            self.productCategoryId = productCategoryId
            self.purchaseOrderNumber = purchaseOrderNumber
            self.skanAppId = skanAppId
            self.startDate = startDate
            self.startDateTime = startDateTime
            self.state = state
            self.status = status
            self.tags = tags
            self.targetedPgDealId = targetedPgDealId
            self.targetsAmazonDeal = targetsAmazonDeal
        }
    }
}

extension Amazon.Ads.DSP.ForecastCampaign.Countries {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AE": .ae
            case "AR": .ar
            case "AT": .at
            case "AU": .au
            case "BE": .be
            case "BG": .bg
            case "BH": .bh
            case "BR": .br
            case "CA": .ca
            case "CH": .ch
            case "CL": .cl
            case "CO": .co
            case "CR": .cr
            case "CY": .cy
            case "CZ": .cz
            case "DE": .de
            case "DK": .dk
            case "DO": .`do`
            case "DZ": .dz
            case "EC": .ec
            case "EE": .ee
            case "EG": .eg
            case "ES": .es
            case "FI": .fi
            case "FR": .fr
            case "GB": .gb
            case "GR": .gr
            case "GT": .gt
            case "HK": .hk
            case "HN": .hn
            case "HR": .hr
            case "HU": .hu
            case "ID": .id
            case "IE": .ie
            case "IL": .il
            case "IN": .`in`
            case "IT": .it
            case "JM": .jm
            case "JO": .jo
            case "JP": .jp
            case "KW": .kw
            case "LT": .lt
            case "LU": .lu
            case "LV": .lv
            case "MA": .ma
            case "MX": .mx
            case "MY": .my
            case "NL": .nl
            case "NO": .no
            case "NZ": .nz
            case "OM": .om
            case "PA": .pa
            case "PE": .pe
            case "PH": .ph
            case "PK": .pk
            case "PL": .pl
            case "PR": .pr
            case "PT": .pt
            case "PY": .py
            case "QA": .qa
            case "RO": .ro
            case "SA": .sa
            case "SE": .se
            case "SG": .sg
            case "SK": .sk
            case "SV": .sv
            case "TH": .th
            case "TN": .tn
            case "TR": .tr
            case "TW": .tw
            case "US": .us
            case "UY": .uy
            case "VN": .vn
            case "ZA": .za
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ae: "AE"
        case .ar: "AR"
        case .at: "AT"
        case .au: "AU"
        case .be: "BE"
        case .bg: "BG"
        case .bh: "BH"
        case .br: "BR"
        case .ca: "CA"
        case .ch: "CH"
        case .cl: "CL"
        case .co: "CO"
        case .cr: "CR"
        case .cy: "CY"
        case .cz: "CZ"
        case .de: "DE"
        case .dk: "DK"
        case .`do`: "DO"
        case .dz: "DZ"
        case .ec: "EC"
        case .ee: "EE"
        case .eg: "EG"
        case .es: "ES"
        case .fi: "FI"
        case .fr: "FR"
        case .gb: "GB"
        case .gr: "GR"
        case .gt: "GT"
        case .hk: "HK"
        case .hn: "HN"
        case .hr: "HR"
        case .hu: "HU"
        case .id: "ID"
        case .ie: "IE"
        case .il: "IL"
        case .`in`: "IN"
        case .it: "IT"
        case .jm: "JM"
        case .jo: "JO"
        case .jp: "JP"
        case .kw: "KW"
        case .lt: "LT"
        case .lu: "LU"
        case .lv: "LV"
        case .ma: "MA"
        case .mx: "MX"
        case .my: "MY"
        case .nl: "NL"
        case .no: "NO"
        case .nz: "NZ"
        case .om: "OM"
        case .pa: "PA"
        case .pe: "PE"
        case .ph: "PH"
        case .pk: "PK"
        case .pl: "PL"
        case .pr: "PR"
        case .pt: "PT"
        case .py: "PY"
        case .qa: "QA"
        case .ro: "RO"
        case .sa: "SA"
        case .se: "SE"
        case .sg: "SG"
        case .sk: "SK"
        case .sv: "SV"
        case .th: "TH"
        case .tn: "TN"
        case .tr: "TR"
        case .tw: "TW"
        case .us: "US"
        case .uy: "UY"
        case .vn: "VN"
        case .za: "ZA"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.ForecastCampaign.Marketplaces {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AE": .ae
            case "AU": .au
            case "BR": .br
            case "CA": .ca
            case "DE": .de
            case "ES": .es
            case "FR": .fr
            case "GB": .gb
            case "IN": .`in`
            case "IT": .it
            case "JP": .jp
            case "MX": .mx
            case "NL": .nl
            case "SA": .sa
            case "SE": .se
            case "TR": .tr
            case "US": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ae: "AE"
        case .au: "AU"
        case .br: "BR"
        case .ca: "CA"
        case .de: "DE"
        case .es: "ES"
        case .fr: "FR"
        case .gb: "GB"
        case .`in`: "IN"
        case .it: "IT"
        case .jp: "JP"
        case .mx: "MX"
        case .nl: "NL"
        case .sa: "SA"
        case .se: "SE"
        case .tr: "TR"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.ForecastCampaign.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARCHIVED": .archived
            case "ENABLED": .enabled
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .archived: "ARCHIVED"
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.ForecastCampaign {
    public enum Countries: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ae
        case ar
        case at
        case au
        case be
        case bg
        case bh
        case br
        case ca
        case ch
        case cl
        case co
        case cr
        case cy
        case cz
        case de
        case dk
        case `do`
        case dz
        case ec
        case ee
        case eg
        case es
        case fi
        case fr
        case gb
        case gr
        case gt
        case hk
        case hn
        case hr
        case hu
        case id
        case ie
        case il
        case `in`
        case it
        case jm
        case jo
        case jp
        case kw
        case lt
        case lu
        case lv
        case ma
        case mx
        case my
        case nl
        case no
        case nz
        case om
        case pa
        case pe
        case ph
        case pk
        case pl
        case pr
        case pt
        case py
        case qa
        case ro
        case sa
        case se
        case sg
        case sk
        case sv
        case th
        case tn
        case tr
        case tw
        case us
        case uy
        case vn
        case za
        case other(String)
    }
}

extension Amazon.Ads.DSP.ForecastCampaign {
    public enum Marketplaces: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ae
        case au
        case br
        case ca
        case de
        case es
        case fr
        case gb
        case `in`
        case it
        case jp
        case mx
        case nl
        case sa
        case se
        case tr
        case us
        case other(String)
    }
}

extension Amazon.Ads.DSP.ForecastCampaign {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

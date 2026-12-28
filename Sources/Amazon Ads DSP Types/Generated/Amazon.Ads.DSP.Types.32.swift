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
    public struct Campaign: Hashable, Sendable, JSON.Coded {
        @Named("adProduct")
        public let adProduct: Amazon.Ads.DSP.Campaign.AdProduct
        @Named("campaignId")
        public var campaignId: String
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var flights: [Amazon.Ads.DSP.CampaignFlight]
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var optimizations: Amazon.Ads.DSP.CampaignOptimizations
        public var state: Amazon.Ads.DSP.Campaign.State
        public var adomains: [String]?
        @Named("autoCreationSettings")
        public var autoCreationSettings: Amazon.Ads.DSP.AutoCreationSettings?
        public var budgets: [Amazon.Ads.DSP.Budget]?
        public var countries: [Amazon.Ads.DSP.Campaign.Countries]?
        @Named("eligibleAutomatedTargetingTactics")
        public var eligibleAutomatedTargetingTactics: [Amazon.Ads.DSP.TacticKey]?
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fees: [Amazon.Ads.DSP.CampaignFee]?
        public var frequencies: [Amazon.Ads.DSP.Frequency]?
        @Named("ineligibleAutomatedTargetingTactics")
        public var ineligibleAutomatedTargetingTactics: [Amazon.Ads.DSP.IneligibleAutomatedTargetingTactic]?
        public var marketplaces: [Amazon.Ads.DSP.Campaign.Marketplaces]?
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String?
        @Named("skanAppId")
        public var skanAppId: String?
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Amazon.Ads.DSP.Status?
        public var tags: [Amazon.Ads.DSP.Tag]?
        @Named("targetsAmazonDeal")
        public var targetsAmazonDeal: Bool?

        public init(
            campaignId: String,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            flights: [Amazon.Ads.DSP.CampaignFlight],
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            optimizations: Amazon.Ads.DSP.CampaignOptimizations,
            state: Amazon.Ads.DSP.Campaign.State,
            adomains: [String]? = nil,
            autoCreationSettings: Amazon.Ads.DSP.AutoCreationSettings? = nil,
            budgets: [Amazon.Ads.DSP.Budget]? = nil,
            countries: [Amazon.Ads.DSP.Campaign.Countries]? = nil,
            eligibleAutomatedTargetingTactics: [Amazon.Ads.DSP.TacticKey]? = nil,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fees: [Amazon.Ads.DSP.CampaignFee]? = nil,
            frequencies: [Amazon.Ads.DSP.Frequency]? = nil,
            ineligibleAutomatedTargetingTactics: [Amazon.Ads.DSP.IneligibleAutomatedTargetingTactic]? = nil,
            marketplaces: [Amazon.Ads.DSP.Campaign.Marketplaces]? = nil,
            purchaseOrderNumber: String? = nil,
            skanAppId: String? = nil,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Amazon.Ads.DSP.Status? = nil,
            tags: [Amazon.Ads.DSP.Tag]? = nil,
            targetsAmazonDeal: Bool? = nil
        ) {
            self.campaignId = campaignId
            self.creationDateTime = creationDateTime
            self.flights = flights
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.name = name
            self.optimizations = optimizations
            self.state = state
            self.adomains = adomains
            self.autoCreationSettings = autoCreationSettings
            self.budgets = budgets
            self.countries = countries
            self.eligibleAutomatedTargetingTactics = eligibleAutomatedTargetingTactics
            self.endDateTime = endDateTime
            self.fees = fees
            self.frequencies = frequencies
            self.ineligibleAutomatedTargetingTactics = ineligibleAutomatedTargetingTactics
            self.marketplaces = marketplaces
            self.purchaseOrderNumber = purchaseOrderNumber
            self.skanAppId = skanAppId
            self.startDateTime = startDateTime
            self.status = status
            self.tags = tags
            self.targetsAmazonDeal = targetsAmazonDeal
            self.adProduct = .amazonDsp
        }

        private init(
            adProduct: Amazon.Ads.DSP.Campaign.AdProduct,
            campaignId: String,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            flights: [Amazon.Ads.DSP.CampaignFlight],
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            optimizations: Amazon.Ads.DSP.CampaignOptimizations,
            state: Amazon.Ads.DSP.Campaign.State,
            adomains: [String]?,
            autoCreationSettings: Amazon.Ads.DSP.AutoCreationSettings?,
            budgets: [Amazon.Ads.DSP.Budget]?,
            countries: [Amazon.Ads.DSP.Campaign.Countries]?,
            eligibleAutomatedTargetingTactics: [Amazon.Ads.DSP.TacticKey]?,
            endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            fees: [Amazon.Ads.DSP.CampaignFee]?,
            frequencies: [Amazon.Ads.DSP.Frequency]?,
            ineligibleAutomatedTargetingTactics: [Amazon.Ads.DSP.IneligibleAutomatedTargetingTactic]?,
            marketplaces: [Amazon.Ads.DSP.Campaign.Marketplaces]?,
            purchaseOrderNumber: String?,
            skanAppId: String?,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            status: Amazon.Ads.DSP.Status?,
            tags: [Amazon.Ads.DSP.Tag]?,
            targetsAmazonDeal: Bool?
        ) {
            self.adProduct = adProduct
            self.campaignId = campaignId
            self.creationDateTime = creationDateTime
            self.flights = flights
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.name = name
            self.optimizations = optimizations
            self.state = state
            self.adomains = adomains
            self.autoCreationSettings = autoCreationSettings
            self.budgets = budgets
            self.countries = countries
            self.eligibleAutomatedTargetingTactics = eligibleAutomatedTargetingTactics
            self.endDateTime = endDateTime
            self.fees = fees
            self.frequencies = frequencies
            self.ineligibleAutomatedTargetingTactics = ineligibleAutomatedTargetingTactics
            self.marketplaces = marketplaces
            self.purchaseOrderNumber = purchaseOrderNumber
            self.skanAppId = skanAppId
            self.startDateTime = startDateTime
            self.status = status
            self.tags = tags
            self.targetsAmazonDeal = targetsAmazonDeal
        }
    }
}

extension Amazon.Ads.DSP.Campaign.AdProduct {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.Campaign.Countries {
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

extension Amazon.Ads.DSP.Campaign.Marketplaces {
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

extension Amazon.Ads.DSP.Campaign.State {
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

extension Amazon.Ads.DSP.Campaign {
    public enum AdProduct: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonDsp = "AMAZON_DSP"
    }
}

extension Amazon.Ads.DSP.Campaign {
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

extension Amazon.Ads.DSP.Campaign {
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

extension Amazon.Ads.DSP.Campaign {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}

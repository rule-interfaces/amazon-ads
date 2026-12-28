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
    public struct LocationIndex: Hashable, Sendable, JSON.Coded {
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("indexId")
        public var indexId: String
        @Named("indexName")
        public var indexName: String
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Amazon.Ads.DSP.LocationIndex.Status
        @Named("countryCode")
        public var countryCode: Amazon.Ads.DSP.LocationIndex.CountryCode?
        @Named("indexData")
        public var indexData: Amazon.Ads.DSP.IndexValues?

        public init(
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            indexId: String,
            indexName: String,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Amazon.Ads.DSP.LocationIndex.Status,
            countryCode: Amazon.Ads.DSP.LocationIndex.CountryCode? = nil,
            indexData: Amazon.Ads.DSP.IndexValues? = nil
        ) {
            self.creationDateTime = creationDateTime
            self.indexId = indexId
            self.indexName = indexName
            self.lastUpdatedDateTime = lastUpdatedDateTime
            self.status = status
            self.countryCode = countryCode
            self.indexData = indexData
        }
    }
}

extension Amazon.Ads.DSP.LocationIndex.CountryCode {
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

extension Amazon.Ads.DSP.LocationIndex.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "FAILED": .failed
            case "PENDING": .pending
            case "UPDATE_FAILED": .updateFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .failed: "FAILED"
        case .pending: "PENDING"
        case .updateFailed: "UPDATE_FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.LocationIndex {
    public enum CountryCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Amazon.Ads.DSP.LocationIndex {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case failed
        case pending
        case updateFailed
        case other(String)
    }
}

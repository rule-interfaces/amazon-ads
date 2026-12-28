import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoalSettings: Hashable, Sendable, JSON.Coded {
        public var goal: Amazon.Ads.DSP.GoalSettings.Goal
        public var kpi: Amazon.Ads.DSP.GoalSettings.Kpi
        @Named("currencyCode")
        public var currencyCode: Amazon.Ads.DSP.GoalSettings.CurrencyCode?
        @Named("kpiValue")
        public var kpiValue: Double?

        public init(goal: Amazon.Ads.DSP.GoalSettings.Goal, kpi: Amazon.Ads.DSP.GoalSettings.Kpi, currencyCode: Amazon.Ads.DSP.GoalSettings.CurrencyCode? = nil, kpiValue: Double? = nil) {
            self.goal = goal
            self.kpi = kpi
            self.currencyCode = currencyCode
            self.kpiValue = kpiValue
        }
    }
}

extension Amazon.Ads.DSP.GoalSettings.CurrencyCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AED": .aed
            case "ARS": .ars
            case "AUD": .aud
            case "BGN": .bgn
            case "BHD": .bhd
            case "BOB": .bob
            case "BRL": .brl
            case "CAD": .cad
            case "CHF": .chf
            case "CLP": .clp
            case "CNY": .cny
            case "COP": .cop
            case "CRC": .crc
            case "CZK": .czk
            case "DKK": .dkk
            case "DOP": .dop
            case "DZD": .dzd
            case "EUR": .eur
            case "GBP": .gbp
            case "GTQ": .gtq
            case "HKD": .hkd
            case "HNL": .hnl
            case "HRK": .hrk
            case "HUF": .huf
            case "IDR": .idr
            case "ILS": .ils
            case "INR": .inr
            case "JMD": .jmd
            case "JPY": .jpy
            case "KRW": .krw
            case "KWD": .kwd
            case "MAD": .mad
            case "MXN": .mxn
            case "MYR": .myr
            case "NOK": .nok
            case "NZD": .nzd
            case "PAB": .pab
            case "PEN": .pen
            case "PHP": .php
            case "PKR": .pkr
            case "PYG": .pyg
            case "QAR": .qar
            case "RON": .ron
            case "RSD": .rsd
            case "RUB": .rub
            case "SAR": .sar
            case "SEK": .sek
            case "SGD": .sgd
            case "THB": .thb
            case "TND": .tnd
            case "TRY": .`try`
            case "TWD": .twd
            case "UAH": .uah
            case "USD": .usd
            case "UYU": .uyu
            case "VND": .vnd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aed: "AED"
        case .ars: "ARS"
        case .aud: "AUD"
        case .bgn: "BGN"
        case .bhd: "BHD"
        case .bob: "BOB"
        case .brl: "BRL"
        case .cad: "CAD"
        case .chf: "CHF"
        case .clp: "CLP"
        case .cny: "CNY"
        case .cop: "COP"
        case .crc: "CRC"
        case .czk: "CZK"
        case .dkk: "DKK"
        case .dop: "DOP"
        case .dzd: "DZD"
        case .eur: "EUR"
        case .gbp: "GBP"
        case .gtq: "GTQ"
        case .hkd: "HKD"
        case .hnl: "HNL"
        case .hrk: "HRK"
        case .huf: "HUF"
        case .idr: "IDR"
        case .ils: "ILS"
        case .inr: "INR"
        case .jmd: "JMD"
        case .jpy: "JPY"
        case .krw: "KRW"
        case .kwd: "KWD"
        case .mad: "MAD"
        case .mxn: "MXN"
        case .myr: "MYR"
        case .nok: "NOK"
        case .nzd: "NZD"
        case .pab: "PAB"
        case .pen: "PEN"
        case .php: "PHP"
        case .pkr: "PKR"
        case .pyg: "PYG"
        case .qar: "QAR"
        case .ron: "RON"
        case .rsd: "RSD"
        case .rub: "RUB"
        case .sar: "SAR"
        case .sek: "SEK"
        case .sgd: "SGD"
        case .thb: "THB"
        case .tnd: "TND"
        case .`try`: "TRY"
        case .twd: "TWD"
        case .uah: "UAH"
        case .usd: "USD"
        case .uyu: "UYU"
        case .vnd: "VND"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.GoalSettings.Goal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWARENESS": .awareness
            case "CONSIDERATION": .consideration
            case "CONVERSIONS": .conversions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awareness: "AWARENESS"
        case .consideration: "CONSIDERATION"
        case .conversions: "CONVERSIONS"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.GoalSettings.Kpi {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLICK_THROUGH_RATE": .clickThroughRate
            case "COMBINED_RETURN_ON_AD_SPEND": .combinedReturnOnAdSpend
            case "COST_PER_ACTION": .costPerAction
            case "COST_PER_CLICK": .costPerClick
            case "COST_PER_CONVERSION_OFF_AMAZON": .costPerConversionOffAmazon
            case "COST_PER_DETAIL_PAGE_VIEW": .costPerDetailPageView
            case "COST_PER_FIRST_APP_OPEN": .costPerFirstAppOpen
            case "COST_PER_INSTALL": .costPerInstall
            case "COST_PER_SIGN_UP": .costPerSignUp
            case "COST_PER_VIDEO_COMPLETION": .costPerVideoCompletion
            case "DETAIL_PAGE_VIEW_RATE": .detailPageViewRate
            case "FREQUENCY_AVERAGE": .frequencyAverage
            case "REACH": .reach
            case "RETURN_ON_AD_SPEND": .returnOnAdSpend
            case "ROAS": .roas
            case "ROAS_COMBINED": .roasCombined
            case "ROAS_PROMOTED": .roasPromoted
            case "TOTAL_RETURN_ON_AD_SPEND": .totalReturnOnAdSpend
            case "VIDEO_COMPLETION_RATE": .videoCompletionRate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clickThroughRate: "CLICK_THROUGH_RATE"
        case .combinedReturnOnAdSpend: "COMBINED_RETURN_ON_AD_SPEND"
        case .costPerAction: "COST_PER_ACTION"
        case .costPerClick: "COST_PER_CLICK"
        case .costPerConversionOffAmazon: "COST_PER_CONVERSION_OFF_AMAZON"
        case .costPerDetailPageView: "COST_PER_DETAIL_PAGE_VIEW"
        case .costPerFirstAppOpen: "COST_PER_FIRST_APP_OPEN"
        case .costPerInstall: "COST_PER_INSTALL"
        case .costPerSignUp: "COST_PER_SIGN_UP"
        case .costPerVideoCompletion: "COST_PER_VIDEO_COMPLETION"
        case .detailPageViewRate: "DETAIL_PAGE_VIEW_RATE"
        case .frequencyAverage: "FREQUENCY_AVERAGE"
        case .reach: "REACH"
        case .returnOnAdSpend: "RETURN_ON_AD_SPEND"
        case .roas: "ROAS"
        case .roasCombined: "ROAS_COMBINED"
        case .roasPromoted: "ROAS_PROMOTED"
        case .totalReturnOnAdSpend: "TOTAL_RETURN_ON_AD_SPEND"
        case .videoCompletionRate: "VIDEO_COMPLETION_RATE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.GoalSettings {
    public enum CurrencyCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aed
        case ars
        case aud
        case bgn
        case bhd
        case bob
        case brl
        case cad
        case chf
        case clp
        case cny
        case cop
        case crc
        case czk
        case dkk
        case dop
        case dzd
        case eur
        case gbp
        case gtq
        case hkd
        case hnl
        case hrk
        case huf
        case idr
        case ils
        case inr
        case jmd
        case jpy
        case krw
        case kwd
        case mad
        case mxn
        case myr
        case nok
        case nzd
        case pab
        case pen
        case php
        case pkr
        case pyg
        case qar
        case ron
        case rsd
        case rub
        case sar
        case sek
        case sgd
        case thb
        case tnd
        case `try`
        case twd
        case uah
        case usd
        case uyu
        case vnd
        case other(String)
    }
}

extension Amazon.Ads.DSP.GoalSettings {
    public enum Goal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awareness
        case consideration
        case conversions
        case other(String)
    }
}

extension Amazon.Ads.DSP.GoalSettings {
    public enum Kpi: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clickThroughRate
        case combinedReturnOnAdSpend
        case costPerAction
        case costPerClick
        case costPerConversionOffAmazon
        case costPerDetailPageView
        case costPerFirstAppOpen
        case costPerInstall
        case costPerSignUp
        case costPerVideoCompletion
        case detailPageViewRate
        case frequencyAverage
        case reach
        case returnOnAdSpend
        case roas
        case roasCombined
        case roasPromoted
        case totalReturnOnAdSpend
        case videoCompletionRate
        case other(String)
    }
}

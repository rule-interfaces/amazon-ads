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
    public struct FlightForecast: Hashable, Sendable, JSON.Coded {
        @Named("flightId")
        public var flightId: String
        @Named("forecastEndDateTime")
        public var forecastEndDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("forecastStartDateTime")
        public var forecastStartDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("additionalSpendPotential")
        public var additionalSpendPotential: Double?
        @Named("budgetAtRisk")
        public var budgetAtRisk: Amazon.Ads.DSP.MonetaryBudget?
        @Named("currencyCode")
        public var currencyCode: Amazon.Ads.DSP.FlightForecast.CurrencyCode?
        public var curves: [Amazon.Ads.DSP.Curve]?
        @Named("deliverInFullConfidence")
        public var deliverInFullConfidence: Amazon.Ads.DSP.DeliverInFullConfidence?
        @Named("deliveryRate")
        public var deliveryRate: Double?
        public var insights: Amazon.Ads.DSP.FlightForecastInsights?
        public var metrics: [Amazon.Ads.DSP.ForecastMetric]?
        @Named("projectedSpend")
        public var projectedSpend: Double?
        public var replanning: [Amazon.Ads.DSP.Replanning]?
        public var spend: Double?
        @Named("totalBudget")
        public var totalBudget: Amazon.Ads.DSP.MonetaryBudget?
        public var warnings: [Amazon.Ads.DSP.Warning]?

        public init(
            flightId: String,
            forecastEndDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            forecastStartDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            additionalSpendPotential: Double? = nil,
            budgetAtRisk: Amazon.Ads.DSP.MonetaryBudget? = nil,
            currencyCode: Amazon.Ads.DSP.FlightForecast.CurrencyCode? = nil,
            curves: [Amazon.Ads.DSP.Curve]? = nil,
            deliverInFullConfidence: Amazon.Ads.DSP.DeliverInFullConfidence? = nil,
            deliveryRate: Double? = nil,
            insights: Amazon.Ads.DSP.FlightForecastInsights? = nil,
            metrics: [Amazon.Ads.DSP.ForecastMetric]? = nil,
            projectedSpend: Double? = nil,
            replanning: [Amazon.Ads.DSP.Replanning]? = nil,
            spend: Double? = nil,
            totalBudget: Amazon.Ads.DSP.MonetaryBudget? = nil,
            warnings: [Amazon.Ads.DSP.Warning]? = nil
        ) {
            self.flightId = flightId
            self.forecastEndDateTime = forecastEndDateTime
            self.forecastStartDateTime = forecastStartDateTime
            self.additionalSpendPotential = additionalSpendPotential
            self.budgetAtRisk = budgetAtRisk
            self.currencyCode = currencyCode
            self.curves = curves
            self.deliverInFullConfidence = deliverInFullConfidence
            self.deliveryRate = deliveryRate
            self.insights = insights
            self.metrics = metrics
            self.projectedSpend = projectedSpend
            self.replanning = replanning
            self.spend = spend
            self.totalBudget = totalBudget
            self.warnings = warnings
        }
    }
}

extension Amazon.Ads.DSP.FlightForecast.CurrencyCode {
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

extension Amazon.Ads.DSP.FlightForecast {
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

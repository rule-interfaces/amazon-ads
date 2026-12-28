import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonetaryBudget: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: Amazon.Ads.Sponsored.Products.Global.MonetaryBudget.CurrencyCode
        public var value: Double
        @Named("ruleValue")
        public var ruleValue: Double?

        public init(currencyCode: Amazon.Ads.Sponsored.Products.Global.MonetaryBudget.CurrencyCode, value: Double, ruleValue: Double? = nil) {
            self.currencyCode = currencyCode
            self.value = value
            self.ruleValue = ruleValue
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.MonetaryBudget.CurrencyCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AED": .aed
            case "AUD": .aud
            case "BRL": .brl
            case "CAD": .cad
            case "CHF": .chf
            case "CNY": .cny
            case "DKK": .dkk
            case "EGP": .egp
            case "EUR": .eur
            case "GBP": .gbp
            case "INR": .inr
            case "JPY": .jpy
            case "MXN": .mxn
            case "MXP": .mxp
            case "NGN": .ngn
            case "NOK": .nok
            case "NZD": .nzd
            case "PLN": .pln
            case "SAR": .sar
            case "SEK": .sek
            case "SGD": .sgd
            case "TRY": .`try`
            case "USD": .usd
            case "ZAR": .zar
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aed: "AED"
        case .aud: "AUD"
        case .brl: "BRL"
        case .cad: "CAD"
        case .chf: "CHF"
        case .cny: "CNY"
        case .dkk: "DKK"
        case .egp: "EGP"
        case .eur: "EUR"
        case .gbp: "GBP"
        case .inr: "INR"
        case .jpy: "JPY"
        case .mxn: "MXN"
        case .mxp: "MXP"
        case .ngn: "NGN"
        case .nok: "NOK"
        case .nzd: "NZD"
        case .pln: "PLN"
        case .sar: "SAR"
        case .sek: "SEK"
        case .sgd: "SGD"
        case .`try`: "TRY"
        case .usd: "USD"
        case .zar: "ZAR"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.MonetaryBudget {
    public enum CurrencyCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aed
        case aud
        case brl
        case cad
        case chf
        case cny
        case dkk
        case egp
        case eur
        case gbp
        case inr
        case jpy
        case mxn
        case mxp
        case ngn
        case nok
        case nzd
        case pln
        case sar
        case sek
        case sgd
        case `try`
        case usd
        case zar
        case other(String)
    }
}

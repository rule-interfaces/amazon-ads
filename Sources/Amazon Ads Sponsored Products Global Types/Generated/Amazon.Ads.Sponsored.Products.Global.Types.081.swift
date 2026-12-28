import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAdGroupBidMarketplaceSetting: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: Amazon.Ads.Sponsored.Products.Global.CreateAdGroupBidMarketplaceSetting.CurrencyCode
        public var marketplace: Amazon.Ads.Sponsored.Products.Global.CreateAdGroupBidMarketplaceSetting.Marketplace
        @Named("defaultBid")
        public var defaultBid: Double?

        public init(
            currencyCode: Amazon.Ads.Sponsored.Products.Global.CreateAdGroupBidMarketplaceSetting.CurrencyCode,
            marketplace: Amazon.Ads.Sponsored.Products.Global.CreateAdGroupBidMarketplaceSetting.Marketplace,
            defaultBid: Double? = nil
        ) {
            self.currencyCode = currencyCode
            self.marketplace = marketplace
            self.defaultBid = defaultBid
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateAdGroupBidMarketplaceSetting.CurrencyCode {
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

extension Amazon.Ads.Sponsored.Products.Global.CreateAdGroupBidMarketplaceSetting.Marketplace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AE": .ae
            case "AU": .au
            case "BE": .be
            case "BR": .br
            case "CA": .ca
            case "DE": .de
            case "EG": .eg
            case "ES": .es
            case "FR": .fr
            case "GB": .gb
            case "IN": .`in`
            case "IT": .it
            case "JP": .jp
            case "MX": .mx
            case "NL": .nl
            case "PL": .pl
            case "SA": .sa
            case "SE": .se
            case "SG": .sg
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
        case .be: "BE"
        case .br: "BR"
        case .ca: "CA"
        case .de: "DE"
        case .eg: "EG"
        case .es: "ES"
        case .fr: "FR"
        case .gb: "GB"
        case .`in`: "IN"
        case .it: "IT"
        case .jp: "JP"
        case .mx: "MX"
        case .nl: "NL"
        case .pl: "PL"
        case .sa: "SA"
        case .se: "SE"
        case .sg: "SG"
        case .tr: "TR"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.CreateAdGroupBidMarketplaceSetting {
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

extension Amazon.Ads.Sponsored.Products.Global.CreateAdGroupBidMarketplaceSetting {
    public enum Marketplace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ae
        case au
        case be
        case br
        case ca
        case de
        case eg
        case es
        case fr
        case gb
        case `in`
        case it
        case jp
        case mx
        case nl
        case pl
        case sa
        case se
        case sg
        case tr
        case us
        case other(String)
    }
}

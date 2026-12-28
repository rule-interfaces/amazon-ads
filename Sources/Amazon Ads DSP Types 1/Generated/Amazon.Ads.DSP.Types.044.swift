import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fee: Hashable, Sendable, JSON.Coded {
        @Named("addToBudgetSpentAmount")
        public var addToBudgetSpentAmount: Bool
        @Named("feeType")
        public var feeType: Amazon.Ads.DSP.Fee.FeeType
        @Named("feeValue")
        public var feeValue: Double
        @Named("feeValueType")
        public var feeValueType: Amazon.Ads.DSP.Fee.FeeValueType
        @Named("thirdPartyProvider")
        public var thirdPartyProvider: Amazon.Ads.DSP.Fee.ThirdPartyProvider
        @Named("currencyCode")
        public var currencyCode: Amazon.Ads.DSP.Fee.CurrencyCode?

        public init(
            addToBudgetSpentAmount: Bool,
            feeType: Amazon.Ads.DSP.Fee.FeeType,
            feeValue: Double,
            feeValueType: Amazon.Ads.DSP.Fee.FeeValueType,
            thirdPartyProvider: Amazon.Ads.DSP.Fee.ThirdPartyProvider,
            currencyCode: Amazon.Ads.DSP.Fee.CurrencyCode? = nil
        ) {
            self.addToBudgetSpentAmount = addToBudgetSpentAmount
            self.feeType = feeType
            self.feeValue = feeValue
            self.feeValueType = feeValueType
            self.thirdPartyProvider = thirdPartyProvider
            self.currencyCode = currencyCode
        }
    }
}

extension Amazon.Ads.DSP.Fee.CurrencyCode {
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

extension Amazon.Ads.DSP.Fee.FeeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON_AUDIENCE": .amazonAudience
            case "AMAZON_DSP": .amazonDsp
            case "MANAGED_SERVICE_FEE": .managedServiceFee
            case "OMNICHANNEL_METRICS": .omnichannelMetrics
            case "THIRD_PARTY_APPLIED": .thirdPartyApplied
            case "THIRD_PARTY_AUDIENCE": .thirdPartyAudience
            case "THIRD_PARTY_TARGETING": .thirdPartyTargeting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazonAudience: "AMAZON_AUDIENCE"
        case .amazonDsp: "AMAZON_DSP"
        case .managedServiceFee: "MANAGED_SERVICE_FEE"
        case .omnichannelMetrics: "OMNICHANNEL_METRICS"
        case .thirdPartyApplied: "THIRD_PARTY_APPLIED"
        case .thirdPartyAudience: "THIRD_PARTY_AUDIENCE"
        case .thirdPartyTargeting: "THIRD_PARTY_TARGETING"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.Fee.FeeValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXED_CPM": .fixedCpm
            case "PERCENTAGE_OF_BUDGET": .percentageOfBudget
            case "PERCENTAGE_OF_SUPPLY_COST": .percentageOfSupplyCost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedCpm: "FIXED_CPM"
        case .percentageOfBudget: "PERCENTAGE_OF_BUDGET"
        case .percentageOfSupplyCost: "PERCENTAGE_OF_SUPPLY_COST"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.Fee.ThirdPartyProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COM_SCORE": .comScore
            case "CPM_1": .cpm1
            case "CPM_2": .cpm2
            case "CPM_3": .cpm3
            case "DOUBLE_CLICK_CAMPAIGN_MANAGER": .doubleClickCampaignManager
            case "DOUBLE_VERIFY": .doubleVerify
            case "INTEGRAL_AD_SCIENCE": .integralAdScience
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comScore: "COM_SCORE"
        case .cpm1: "CPM_1"
        case .cpm2: "CPM_2"
        case .cpm3: "CPM_3"
        case .doubleClickCampaignManager: "DOUBLE_CLICK_CAMPAIGN_MANAGER"
        case .doubleVerify: "DOUBLE_VERIFY"
        case .integralAdScience: "INTEGRAL_AD_SCIENCE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.Fee {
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

extension Amazon.Ads.DSP.Fee {
    public enum FeeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonAudience
        case amazonDsp
        case managedServiceFee
        case omnichannelMetrics
        case thirdPartyApplied
        case thirdPartyAudience
        case thirdPartyTargeting
        case other(String)
    }
}

extension Amazon.Ads.DSP.Fee {
    public enum FeeValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedCpm
        case percentageOfBudget
        case percentageOfSupplyCost
        case other(String)
    }
}

extension Amazon.Ads.DSP.Fee {
    public enum ThirdPartyProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comScore
        case cpm1
        case cpm2
        case cpm3
        case doubleClickCampaignManager
        case doubleVerify
        case integralAdScience
        case other(String)
    }
}

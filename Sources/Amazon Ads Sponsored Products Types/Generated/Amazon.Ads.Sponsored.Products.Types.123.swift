import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateGlobalStoreSettings: Hashable, Sendable, JSON.Coded {
        @Named("catalogSourceMarketplace")
        public var catalogSourceMarketplace: Amazon.Ads.Sponsored.Products.CreateGlobalStoreSettings.CatalogSourceMarketplace?

        public init(catalogSourceMarketplace: Amazon.Ads.Sponsored.Products.CreateGlobalStoreSettings.CatalogSourceMarketplace? = nil) {
            self.catalogSourceMarketplace = catalogSourceMarketplace
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateGlobalStoreSettings.CatalogSourceMarketplace {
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
            case "IE": .ie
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
            case "ZA": .za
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
        case .ie: "IE"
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
        case .za: "ZA"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.CreateGlobalStoreSettings {
    public enum CatalogSourceMarketplace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case ie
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
        case za
        case other(String)
    }
}

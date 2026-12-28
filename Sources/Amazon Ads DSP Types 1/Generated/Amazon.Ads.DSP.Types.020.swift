public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetTargetTypeFilter: Hashable, Sendable, JSON.Coded {
        public var include: [Amazon.Ads.DSP.TargetTargetTypeFilter.Include]

        public init(include: [Amazon.Ads.DSP.TargetTargetTypeFilter.Include]) {
            self.include = include
        }
    }
}

extension Amazon.Ads.DSP.TargetTargetTypeFilter.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AD_INITIATION": .adInitiation
            case "AD_PLAYER_SIZE": .adPlayerSize
            case "APP": .app
            case "AUDIENCE": .audience
            case "BRAND_SAFETY_CATEGORY": .brandSafetyCategory
            case "BRAND_SAFETY_TIER": .brandSafetyTier
            case "CONTENT_CATEGORY": .contentCategory
            case "CONTENT_GENRE": .contentGenre
            case "CONTENT_INSTREAM_POSITION": .contentInstreamPosition
            case "CONTENT_OUTSTREAM_POSITION": .contentOutstreamPosition
            case "CONTENT_RATING": .contentRating
            case "DAYPART": .daypart
            case "DEVICE": .device
            case "DOMAIN": .domain
            case "FOLD_POSITION": .foldPosition
            case "INVENTORY_SOURCE": .inventorySource
            case "KEYWORD": .keyword
            case "LOCATION": .location
            case "NATIVE_CONTENT_POSITION": .nativeContentPosition
            case "PLACEMENT_TYPE": .placementType
            case "PRODUCT": .product
            case "PRODUCT_CATEGORY": .productCategory
            case "THEME": .theme
            case "THIRD_PARTY": .thirdParty
            case "VIDEO_AD_FORMAT": .videoAdFormat
            case "VIDEO_CONTENT_DURATION": .videoContentDuration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adInitiation: "AD_INITIATION"
        case .adPlayerSize: "AD_PLAYER_SIZE"
        case .app: "APP"
        case .audience: "AUDIENCE"
        case .brandSafetyCategory: "BRAND_SAFETY_CATEGORY"
        case .brandSafetyTier: "BRAND_SAFETY_TIER"
        case .contentCategory: "CONTENT_CATEGORY"
        case .contentGenre: "CONTENT_GENRE"
        case .contentInstreamPosition: "CONTENT_INSTREAM_POSITION"
        case .contentOutstreamPosition: "CONTENT_OUTSTREAM_POSITION"
        case .contentRating: "CONTENT_RATING"
        case .daypart: "DAYPART"
        case .device: "DEVICE"
        case .domain: "DOMAIN"
        case .foldPosition: "FOLD_POSITION"
        case .inventorySource: "INVENTORY_SOURCE"
        case .keyword: "KEYWORD"
        case .location: "LOCATION"
        case .nativeContentPosition: "NATIVE_CONTENT_POSITION"
        case .placementType: "PLACEMENT_TYPE"
        case .product: "PRODUCT"
        case .productCategory: "PRODUCT_CATEGORY"
        case .theme: "THEME"
        case .thirdParty: "THIRD_PARTY"
        case .videoAdFormat: "VIDEO_AD_FORMAT"
        case .videoContentDuration: "VIDEO_CONTENT_DURATION"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.TargetTargetTypeFilter {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adInitiation
        case adPlayerSize
        case app
        case audience
        case brandSafetyCategory
        case brandSafetyTier
        case contentCategory
        case contentGenre
        case contentInstreamPosition
        case contentOutstreamPosition
        case contentRating
        case daypart
        case device
        case domain
        case foldPosition
        case inventorySource
        case keyword
        case location
        case nativeContentPosition
        case placementType
        case product
        case productCategory
        case theme
        case thirdParty
        case videoAdFormat
        case videoContentDuration
        case other(String)
    }
}

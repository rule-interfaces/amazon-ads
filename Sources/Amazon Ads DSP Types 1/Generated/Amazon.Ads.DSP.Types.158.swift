import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDoubleVerifyBrandSafety: Hashable, Sendable, JSON.Coded {
        @Named("appAgeRating")
        public var appAgeRating: [Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety.AppAgeRating]?
        @Named("appStarRating")
        public var appStarRating: Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety.AppStarRating?
        @Named("contentCategories")
        public var contentCategories: [Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety.ContentCategories]?
        @Named("contentCategoriesWithRisk")
        public var contentCategoriesWithRisk: [Amazon.Ads.DSP.CreateDVBrandSafetyContentCategoriesWithRiskMap]?
        @Named("excludeAppsWithInsufficientRating")
        public var excludeAppsWithInsufficientRating: Bool?
        @Named("unknownContent")
        public var unknownContent: Bool?

        public init(
            appAgeRating: [Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety.AppAgeRating]? = nil,
            appStarRating: Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety.AppStarRating? = nil,
            contentCategories: [Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety.ContentCategories]? = nil,
            contentCategoriesWithRisk: [Amazon.Ads.DSP.CreateDVBrandSafetyContentCategoriesWithRiskMap]? = nil,
            excludeAppsWithInsufficientRating: Bool? = nil,
            unknownContent: Bool? = nil
        ) {
            self.appAgeRating = appAgeRating
            self.appStarRating = appStarRating
            self.contentCategories = contentCategories
            self.contentCategoriesWithRisk = contentCategoriesWithRisk
            self.excludeAppsWithInsufficientRating = excludeAppsWithInsufficientRating
            self.unknownContent = unknownContent
        }
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety.AppAgeRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADULTS_ONLY_18_PLUS": .adultsOnly18Plus
            case "EVERYONE_4_PLUS": .everyone4Plus
            case "MATURE_17_PLUS": .mature17Plus
            case "TEENS_12_PLUS": .teens12Plus
            case "TWEENS_9_PLUS": .tweens9Plus
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adultsOnly18Plus: "ADULTS_ONLY_18_PLUS"
        case .everyone4Plus: "EVERYONE_4_PLUS"
        case .mature17Plus: "MATURE_17_PLUS"
        case .teens12Plus: "TEENS_12_PLUS"
        case .tweens9Plus: "TWEENS_9_PLUS"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety.AppStarRating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_ALL": .allowAll
            case "APP_STAR_RATING_LT_1_POINT_5_STARS": .appStarRatingLt1Point5Stars
            case "APP_STAR_RATING_LT_2_POINT_5_STARS": .appStarRatingLt2Point5Stars
            case "APP_STAR_RATING_LT_2_STARS": .appStarRatingLt2Stars
            case "APP_STAR_RATING_LT_3_POINT_5_STARS": .appStarRatingLt3Point5Stars
            case "APP_STAR_RATING_LT_3_STARS": .appStarRatingLt3Stars
            case "APP_STAR_RATING_LT_4_POINT_5_STARS": .appStarRatingLt4Point5Stars
            case "APP_STAR_RATING_LT_4_STARS": .appStarRatingLt4Stars
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "ALLOW_ALL"
        case .appStarRatingLt1Point5Stars: "APP_STAR_RATING_LT_1_POINT_5_STARS"
        case .appStarRatingLt2Point5Stars: "APP_STAR_RATING_LT_2_POINT_5_STARS"
        case .appStarRatingLt2Stars: "APP_STAR_RATING_LT_2_STARS"
        case .appStarRatingLt3Point5Stars: "APP_STAR_RATING_LT_3_POINT_5_STARS"
        case .appStarRatingLt3Stars: "APP_STAR_RATING_LT_3_STARS"
        case .appStarRatingLt4Point5Stars: "APP_STAR_RATING_LT_4_POINT_5_STARS"
        case .appStarRatingLt4Stars: "APP_STAR_RATING_LT_4_STARS"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety.ContentCategories {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AD_SERVER": .adServer
            case "CELEBRITY_GOSSIP": .celebrityGossip
            case "CULTS_SURVIVALISM": .cultsSurvivalism
            case "EXTREME_GRAPHIC": .extremeGraphic
            case "GAMBLING": .gambling
            case "INCENTIVIZED_MALWARE_CLUTTER": .incentivizedMalwareClutter
            case "INFLAMMATORY_POLITICS_NEWS": .inflammatoryPoliticsNews
            case "NEGATIVE_NEWS_FINANCIAL": .negativeNewsFinancial
            case "NEGATIVE_NEWS_PHARMACEUTICAL": .negativeNewsPharmaceutical
            case "NON_STANDARD_CONTENT_NON_ENGLISH": .nonStandardContentNonEnglish
            case "NON_STANDARD_CONTENT_PARKING_PAGE": .nonStandardContentParkingPage
            case "OCCULT": .occult
            case "PIRACY_COPYRIGHT_INFRINGEMENT": .piracyCopyrightInfringement
            case "UNMODERATED_UGC_FORUMS_IMAGES_VIDEO": .unmoderatedUgcForumsImagesVideo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adServer: "AD_SERVER"
        case .celebrityGossip: "CELEBRITY_GOSSIP"
        case .cultsSurvivalism: "CULTS_SURVIVALISM"
        case .extremeGraphic: "EXTREME_GRAPHIC"
        case .gambling: "GAMBLING"
        case .incentivizedMalwareClutter: "INCENTIVIZED_MALWARE_CLUTTER"
        case .inflammatoryPoliticsNews: "INFLAMMATORY_POLITICS_NEWS"
        case .negativeNewsFinancial: "NEGATIVE_NEWS_FINANCIAL"
        case .negativeNewsPharmaceutical: "NEGATIVE_NEWS_PHARMACEUTICAL"
        case .nonStandardContentNonEnglish: "NON_STANDARD_CONTENT_NON_ENGLISH"
        case .nonStandardContentParkingPage: "NON_STANDARD_CONTENT_PARKING_PAGE"
        case .occult: "OCCULT"
        case .piracyCopyrightInfringement: "PIRACY_COPYRIGHT_INFRINGEMENT"
        case .unmoderatedUgcForumsImagesVideo: "UNMODERATED_UGC_FORUMS_IMAGES_VIDEO"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety {
    public enum AppAgeRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adultsOnly18Plus
        case everyone4Plus
        case mature17Plus
        case teens12Plus
        case tweens9Plus
        case unknown
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety {
    public enum AppStarRating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case appStarRatingLt1Point5Stars
        case appStarRatingLt2Point5Stars
        case appStarRatingLt2Stars
        case appStarRatingLt3Point5Stars
        case appStarRatingLt3Stars
        case appStarRatingLt4Point5Stars
        case appStarRatingLt4Stars
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety {
    public enum ContentCategories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adServer
        case celebrityGossip
        case cultsSurvivalism
        case extremeGraphic
        case gambling
        case incentivizedMalwareClutter
        case inflammatoryPoliticsNews
        case negativeNewsFinancial
        case negativeNewsPharmaceutical
        case nonStandardContentNonEnglish
        case nonStandardContentParkingPage
        case occult
        case piracyCopyrightInfringement
        case unmoderatedUgcForumsImagesVideo
        case other(String)
    }
}

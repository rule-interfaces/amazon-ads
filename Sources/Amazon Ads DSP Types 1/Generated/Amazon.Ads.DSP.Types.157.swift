import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDoubleVerifyStandardDisplayBrandSafety: Hashable, Sendable, JSON.Coded {
        @Named("contentCategories")
        public var contentCategories: [Amazon.Ads.DSP.CreateDoubleVerifyStandardDisplayBrandSafety.ContentCategories]?
        @Named("contentCategoriesWithRisk")
        public var contentCategoriesWithRisk: [Amazon.Ads.DSP.CreateDVBrandSafetyContentCategoriesWithRiskMap]?
        @Named("unknownContent")
        public var unknownContent: Bool?

        public init(
            contentCategories: [Amazon.Ads.DSP.CreateDoubleVerifyStandardDisplayBrandSafety.ContentCategories]? = nil,
            contentCategoriesWithRisk: [Amazon.Ads.DSP.CreateDVBrandSafetyContentCategoriesWithRiskMap]? = nil,
            unknownContent: Bool? = nil
        ) {
            self.contentCategories = contentCategories
            self.contentCategoriesWithRisk = contentCategoriesWithRisk
            self.unknownContent = unknownContent
        }
    }
}

extension Amazon.Ads.DSP.CreateDoubleVerifyStandardDisplayBrandSafety.ContentCategories {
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

extension Amazon.Ads.DSP.CreateDoubleVerifyStandardDisplayBrandSafety {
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

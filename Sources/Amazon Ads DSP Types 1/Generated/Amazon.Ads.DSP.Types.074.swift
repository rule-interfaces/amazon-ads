import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBrandSafetyCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("brandSafetyCategory")
        public var brandSafetyCategory: Amazon.Ads.DSP.CreateBrandSafetyCategoryTarget.BrandSafetyCategory

        public init(brandSafetyCategory: Amazon.Ads.DSP.CreateBrandSafetyCategoryTarget.BrandSafetyCategory) {
            self.brandSafetyCategory = brandSafetyCategory
        }
    }
}

extension Amazon.Ads.DSP.CreateBrandSafetyCategoryTarget.BrandSafetyCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCIDENTS_DISASTERS_AND_TRAGEDIES": .accidentsDisastersAndTragedies
            case "ALCOHOL_AND_RELATED_PRODUCTS": .alcoholAndRelatedProducts
            case "BLOOD_GORE_VIOLENCE": .bloodGoreViolence
            case "CRIME": .crime
            case "DRUG_REFERENCES_OR_USE": .drugReferencesOrUse
            case "GAMBLING": .gambling
            case "HIGHLY_DEBATED_SOCIAL_ISSUES": .highlyDebatedSocialIssues
            case "POLITICS": .politics
            case "PROFANITY": .profanity
            case "RELIGIOUS_CONTENT": .religiousContent
            case "SEXUAL_REFERENCES_AND_SUGGESTIVE": .sexualReferencesAndSuggestive
            case "SHOCK_AND_HORROR": .shockAndHorror
            case "TOBACCO_AND_RELATED_PRODUCTS": .tobaccoAndRelatedProducts
            case "UNRATED_MEDIA_CONTENT": .unratedMediaContent
            case "WEAPONS": .weapons
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accidentsDisastersAndTragedies: "ACCIDENTS_DISASTERS_AND_TRAGEDIES"
        case .alcoholAndRelatedProducts: "ALCOHOL_AND_RELATED_PRODUCTS"
        case .bloodGoreViolence: "BLOOD_GORE_VIOLENCE"
        case .crime: "CRIME"
        case .drugReferencesOrUse: "DRUG_REFERENCES_OR_USE"
        case .gambling: "GAMBLING"
        case .highlyDebatedSocialIssues: "HIGHLY_DEBATED_SOCIAL_ISSUES"
        case .politics: "POLITICS"
        case .profanity: "PROFANITY"
        case .religiousContent: "RELIGIOUS_CONTENT"
        case .sexualReferencesAndSuggestive: "SEXUAL_REFERENCES_AND_SUGGESTIVE"
        case .shockAndHorror: "SHOCK_AND_HORROR"
        case .tobaccoAndRelatedProducts: "TOBACCO_AND_RELATED_PRODUCTS"
        case .unratedMediaContent: "UNRATED_MEDIA_CONTENT"
        case .weapons: "WEAPONS"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateBrandSafetyCategoryTarget {
    public enum BrandSafetyCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accidentsDisastersAndTragedies
        case alcoholAndRelatedProducts
        case bloodGoreViolence
        case crime
        case drugReferencesOrUse
        case gambling
        case highlyDebatedSocialIssues
        case politics
        case profanity
        case religiousContent
        case sexualReferencesAndSuggestive
        case shockAndHorror
        case tobaccoAndRelatedProducts
        case unratedMediaContent
        case weapons
        case other(String)
    }
}

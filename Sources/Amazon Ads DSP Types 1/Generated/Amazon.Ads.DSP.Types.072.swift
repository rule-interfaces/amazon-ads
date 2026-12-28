import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateContentGenreTarget: Hashable, Sendable, JSON.Coded {
        @Named("contentGenre")
        public var contentGenre: Amazon.Ads.DSP.CreateContentGenreTarget.ContentGenre

        public init(contentGenre: Amazon.Ads.DSP.CreateContentGenreTarget.ContentGenre) {
            self.contentGenre = contentGenre
        }
    }
}

extension Amazon.Ads.DSP.CreateContentGenreTarget.ContentGenre {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTION": .action
            case "ADVENTURE": .adventure
            case "ALTERNATIVE_ROCK": .alternativeRock
            case "ANIMATION": .animation
            case "ARTS": .arts
            case "BIOGRAPHY": .biography
            case "BLUES": .blues
            case "BUSINESS": .business
            case "CHILDRENS_MUSIC": .childrensMusic
            case "CHRISTIAN_GOSPEL": .christianGospel
            case "CHRISTMAS_HOLIDAY": .christmasHoliday
            case "CLASSICAL": .classical
            case "CLASSIC_ROCK": .classicRock
            case "COLLEGE_RADIO": .collegeRadio
            case "COMEDY": .comedy
            case "COUNTRY": .country
            case "CRIME": .crime
            case "DANCE_DJ": .danceDj
            case "DOCUMENTARY": .documentary
            case "DRAMA": .drama
            case "EASY_LISTENING": .easyListening
            case "EDUCATION": .education
            case "EUROPEAN_POP_FOLK": .europeanPopFolk
            case "FAMILY": .family
            case "FANTASY": .fantasy
            case "FICTION": .fiction
            case "FILM_NOIR": .filmNoir
            case "FOLK": .folk
            case "FRENCH_VARIETY": .frenchVariety
            case "GAME_SHOW": .gameShow
            case "GENRE_NOT_AVAILABLE": .genreNotAvailable
            case "GERMAN_ROCK_POP": .germanRockPop
            case "GOVERNMENT": .government
            case "HARD_ROCK_METAL": .hardRockMetal
            case "HEALTH_AND_FITNESS": .healthAndFitness
            case "HISTORY": .history
            case "HORROR": .horror
            case "INTERNATIONAL": .international
            case "JAPANESE": .japanese
            case "JAZZ": .jazz
            case "KIDS_AND_FAMILY": .kidsAndFamily
            case "LATIN_MUSIC": .latinMusic
            case "LEISURE": .leisure
            case "MISCELLANEOUS": .miscellaneous
            case "MUSIC": .music
            case "MUSICAL": .musical
            case "MUSICALS_CABARET": .musicalsCabaret
            case "MYSTERY": .mystery
            case "NEWS": .news
            case "NEW_AGE": .newAge
            case "OLDIES_ADULT_STANDARDS": .oldiesAdultStandards
            case "POP": .pop
            case "RAP_HIP_HOP": .rapHipHop
            case "RB": .rb
            case "REALITY_TV": .realityTv
            case "REGGAE_ISLAND": .reggaeIsland
            case "RELIGION_AND_SPIRITUALITY": .religionAndSpirituality
            case "ROCK": .rock
            case "ROMANCE": .romance
            case "SCIENCE": .science
            case "SCIENCE_FICTION": .scienceFiction
            case "SHORT": .short
            case "SOCIETY_AND_CULTURE": .societyAndCulture
            case "SOUNDTRACKS": .soundtracks
            case "SPORT": .sport
            case "SUPER_HERO": .superHero
            case "TALK_SHOW": .talkShow
            case "TECHNOLOGY": .technology
            case "THRILLER": .thriller
            case "TRUE_CRIME": .trueCrime
            case "TV_AND_FILM": .tvAndFilm
            case "WAR": .war
            case "WESTERN": .western
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .action: "ACTION"
        case .adventure: "ADVENTURE"
        case .alternativeRock: "ALTERNATIVE_ROCK"
        case .animation: "ANIMATION"
        case .arts: "ARTS"
        case .biography: "BIOGRAPHY"
        case .blues: "BLUES"
        case .business: "BUSINESS"
        case .childrensMusic: "CHILDRENS_MUSIC"
        case .christianGospel: "CHRISTIAN_GOSPEL"
        case .christmasHoliday: "CHRISTMAS_HOLIDAY"
        case .classical: "CLASSICAL"
        case .classicRock: "CLASSIC_ROCK"
        case .collegeRadio: "COLLEGE_RADIO"
        case .comedy: "COMEDY"
        case .country: "COUNTRY"
        case .crime: "CRIME"
        case .danceDj: "DANCE_DJ"
        case .documentary: "DOCUMENTARY"
        case .drama: "DRAMA"
        case .easyListening: "EASY_LISTENING"
        case .education: "EDUCATION"
        case .europeanPopFolk: "EUROPEAN_POP_FOLK"
        case .family: "FAMILY"
        case .fantasy: "FANTASY"
        case .fiction: "FICTION"
        case .filmNoir: "FILM_NOIR"
        case .folk: "FOLK"
        case .frenchVariety: "FRENCH_VARIETY"
        case .gameShow: "GAME_SHOW"
        case .genreNotAvailable: "GENRE_NOT_AVAILABLE"
        case .germanRockPop: "GERMAN_ROCK_POP"
        case .government: "GOVERNMENT"
        case .hardRockMetal: "HARD_ROCK_METAL"
        case .healthAndFitness: "HEALTH_AND_FITNESS"
        case .history: "HISTORY"
        case .horror: "HORROR"
        case .international: "INTERNATIONAL"
        case .japanese: "JAPANESE"
        case .jazz: "JAZZ"
        case .kidsAndFamily: "KIDS_AND_FAMILY"
        case .latinMusic: "LATIN_MUSIC"
        case .leisure: "LEISURE"
        case .miscellaneous: "MISCELLANEOUS"
        case .music: "MUSIC"
        case .musical: "MUSICAL"
        case .musicalsCabaret: "MUSICALS_CABARET"
        case .mystery: "MYSTERY"
        case .news: "NEWS"
        case .newAge: "NEW_AGE"
        case .oldiesAdultStandards: "OLDIES_ADULT_STANDARDS"
        case .pop: "POP"
        case .rapHipHop: "RAP_HIP_HOP"
        case .rb: "RB"
        case .realityTv: "REALITY_TV"
        case .reggaeIsland: "REGGAE_ISLAND"
        case .religionAndSpirituality: "RELIGION_AND_SPIRITUALITY"
        case .rock: "ROCK"
        case .romance: "ROMANCE"
        case .science: "SCIENCE"
        case .scienceFiction: "SCIENCE_FICTION"
        case .short: "SHORT"
        case .societyAndCulture: "SOCIETY_AND_CULTURE"
        case .soundtracks: "SOUNDTRACKS"
        case .sport: "SPORT"
        case .superHero: "SUPER_HERO"
        case .talkShow: "TALK_SHOW"
        case .technology: "TECHNOLOGY"
        case .thriller: "THRILLER"
        case .trueCrime: "TRUE_CRIME"
        case .tvAndFilm: "TV_AND_FILM"
        case .war: "WAR"
        case .western: "WESTERN"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateContentGenreTarget {
    public enum ContentGenre: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case action
        case adventure
        case alternativeRock
        case animation
        case arts
        case biography
        case blues
        case business
        case childrensMusic
        case christianGospel
        case christmasHoliday
        case classical
        case classicRock
        case collegeRadio
        case comedy
        case country
        case crime
        case danceDj
        case documentary
        case drama
        case easyListening
        case education
        case europeanPopFolk
        case family
        case fantasy
        case fiction
        case filmNoir
        case folk
        case frenchVariety
        case gameShow
        case genreNotAvailable
        case germanRockPop
        case government
        case hardRockMetal
        case healthAndFitness
        case history
        case horror
        case international
        case japanese
        case jazz
        case kidsAndFamily
        case latinMusic
        case leisure
        case miscellaneous
        case music
        case musical
        case musicalsCabaret
        case mystery
        case news
        case newAge
        case oldiesAdultStandards
        case pop
        case rapHipHop
        case rb
        case realityTv
        case reggaeIsland
        case religionAndSpirituality
        case rock
        case romance
        case science
        case scienceFiction
        case short
        case societyAndCulture
        case soundtracks
        case sport
        case superHero
        case talkShow
        case technology
        case thriller
        case trueCrime
        case tvAndFilm
        case war
        case western
        case other(String)
    }
}

public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateResponsiveEcommerceSettings: Hashable, Sendable, JSON.Coded {
        @Named("clickTrackingUrls")
        public var clickTrackingUrls: [Amazon.Ads.DSP.CreateCreativeTrackingUrl]?
        @Named("creativePropertiesToOptimize")
        public var creativePropertiesToOptimize: [String]?
        @Named("creativeSizes")
        public var creativeSizes: [Amazon.Ads.DSP.CreateSize]?
        public var disclaimers: String?
        public var headlines: String?
        public var images: [Amazon.Ads.DSP.CreateImage]?
        @Named("impressionTrackingUrls")
        public var impressionTrackingUrls: [Amazon.Ads.DSP.CreateCreativeTrackingUrl]?
        @Named("inventoryTypes")
        public var inventoryTypes: [Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.InventoryTypes]?
        public var language: Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.Language?
        public var logos: Amazon.Ads.DSP.UpdateImage?
        @Named("optimizationGoalKpi")
        public var optimizationGoalKpi: Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.OptimizationGoalKpi?
        public var products: [Amazon.Ads.DSP.CreateAdvertisedProducts]?
        @Named("recAdVariations")
        public var recAdVariations: [Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.RecAdVariations]?
        @Named("responsiveSizingBehavior")
        public var responsiveSizingBehavior: Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.ResponsiveSizingBehavior?
        @Named("supportedThirdPartySellers")
        public var supportedThirdPartySellers: Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.SupportedThirdPartySellers?

        public init(
            clickTrackingUrls: [Amazon.Ads.DSP.CreateCreativeTrackingUrl]? = nil,
            creativePropertiesToOptimize: [String]? = nil,
            creativeSizes: [Amazon.Ads.DSP.CreateSize]? = nil,
            disclaimers: String? = nil,
            headlines: String? = nil,
            images: [Amazon.Ads.DSP.CreateImage]? = nil,
            impressionTrackingUrls: [Amazon.Ads.DSP.CreateCreativeTrackingUrl]? = nil,
            inventoryTypes: [Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.InventoryTypes]? = nil,
            language: Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.Language? = nil,
            logos: Amazon.Ads.DSP.UpdateImage? = nil,
            optimizationGoalKpi: Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.OptimizationGoalKpi? = nil,
            products: [Amazon.Ads.DSP.CreateAdvertisedProducts]? = nil,
            recAdVariations: [Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.RecAdVariations]? = nil,
            responsiveSizingBehavior: Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.ResponsiveSizingBehavior? = nil,
            supportedThirdPartySellers: Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.SupportedThirdPartySellers? = nil
        ) {
            self.clickTrackingUrls = clickTrackingUrls
            self.creativePropertiesToOptimize = creativePropertiesToOptimize
            self.creativeSizes = creativeSizes
            self.disclaimers = disclaimers
            self.headlines = headlines
            self.images = images
            self.impressionTrackingUrls = impressionTrackingUrls
            self.inventoryTypes = inventoryTypes
            self.language = language
            self.logos = logos
            self.optimizationGoalKpi = optimizationGoalKpi
            self.products = products
            self.recAdVariations = recAdVariations
            self.responsiveSizingBehavior = responsiveSizingBehavior
            self.supportedThirdPartySellers = supportedThirdPartySellers
        }
    }
}

extension Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.InventoryTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISPLAY": .display
            case "NATIVE": .native
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .display: "DISPLAY"
        case .native: "NATIVE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aa_ET": .aaEt
            case "ab_GE": .abGe
            case "ae_INT": .aeInt
            case "af_ZA": .afZa
            case "ak_GH": .akGh
            case "am_ET": .amEt
            case "an_ES": .anEs
            case "ar_AE": .arAe
            case "as_IN": .asIn
            case "av_RU": .avRu
            case "ay_BO": .ayBo
            case "az_AZ": .azAz
            case "ba_RU": .baRu
            case "be_BY": .beBy
            case "bg_BG": .bgBg
            case "bh_IN": .bhIn
            case "bi_VU": .biVu
            case "bm_ML": .bmMl
            case "bn_BD": .bnBd
            case "bo_CN": .boCn
            case "br_FR": .brFr
            case "bs_BA": .bsBa
            case "ca_ES": .caEs
            case "ce_RU": .ceRu
            case "ch_GU": .chGu
            case "co_FR": .coFr
            case "cr_CA": .crCa
            case "cs_CZ": .csCz
            case "cu_INT": .cuInt
            case "cv_RU": .cvRu
            case "cy_GB": .cyGb
            case "da_DK": .daDk
            case "de_DE": .deDe
            case "dv_MV": .dvMv
            case "dz_BT": .dzBt
            case "ee_GH": .eeGh
            case "el_GR": .elGr
            case "en_US": .enUs
            case "eo_INT": .eoInt
            case "es_ES": .esEs
            case "et_EE": .etEe
            case "eu_ES": .euEs
            case "fa_IR": .faIr
            case "ff_SN": .ffSn
            case "fi_FI": .fiFi
            case "fj_FJ": .fjFj
            case "fo_FO": .foFo
            case "fr_FR": .frFr
            case "fy_NL": .fyNl
            case "ga_IE": .gaIe
            case "gd_GB": .gdGb
            case "gl_ES": .glEs
            case "gn_PY": .gnPy
            case "gu_IN": .guIn
            case "gv_IM": .gvIm
            case "ha_NG": .haNg
            case "he_IL": .heIl
            case "hi_IN": .hiIn
            case "ho_PG": .hoPg
            case "hr_HR": .hrHr
            case "ht_HT": .htHt
            case "hu_HU": .huHu
            case "hy_AM": .hyAm
            case "hz_NA": .hzNa
            case "ia_INT": .iaInt
            case "id_ID": .idId
            case "ie_INT": .ieInt
            case "ig_NG": .igNg
            case "ii_CN": .iiCn
            case "ik_US": .ikUs
            case "io_INT": .ioInt
            case "is_IS": .isIs
            case "it_IT": .itIt
            case "iu_CA": .iuCa
            case "iw_IL": .iwIl
            case "ja_JP": .jaJp
            case "ji_IL": .jiIl
            case "jv_ID": .jvId
            case "ka_GE": .kaGe
            case "kg_CD": .kgCd
            case "ki_KE": .kiKe
            case "kj_NA": .kjNa
            case "kk_KZ": .kkKz
            case "kl_GL": .klGl
            case "km_KH": .kmKh
            case "kn_IN": .knIn
            case "ko_KR": .koKr
            case "kr_NG": .krNg
            case "ks_IN": .ksIn
            case "ku_TR": .kuTr
            case "kv_RU": .kvRu
            case "kw_GB": .kwGb
            case "ky_KG": .kyKg
            case "la_VA": .laVa
            case "lb_LU": .lbLu
            case "lg_UG": .lgUg
            case "li_NL": .liNl
            case "ln_CD": .lnCd
            case "lo_LA": .loLa
            case "lt_LT": .ltLt
            case "lu_CD": .luCd
            case "lv_LV": .lvLv
            case "mg_MG": .mgMg
            case "mh_MH": .mhMh
            case "mi_NZ": .miNz
            case "mk_MK": .mkMk
            case "ml_IN": .mlIn
            case "mn_MN": .mnMn
            case "mo_MD": .moMd
            case "mr_IN": .mrIn
            case "ms_MY": .msMy
            case "mt_MT": .mtMt
            case "my_MM": .myMm
            case "na_NR": .naNr
            case "nb_NO": .nbNo
            case "nd_ZW": .ndZw
            case "ne_NP": .neNp
            case "ng_NA": .ngNa
            case "nl_NL": .nlNl
            case "nn_NO": .nnNo
            case "no_NO": .noNo
            case "nr_ZA": .nrZa
            case "nv_US": .nvUs
            case "ny_MW": .nyMw
            case "oc_FR": .ocFr
            case "oj_CA": .ojCa
            case "om_ET": .omEt
            case "or_IN": .orIn
            case "os_RU": .osRu
            case "pa_IN": .paIn
            case "pi_IN": .piIn
            case "pl_PL": .plPl
            case "ps_AF": .psAf
            case "pt_PT": .ptPt
            case "qu_PE": .quPe
            case "rm_CH": .rmCh
            case "rn_BI": .rnBi
            case "ro_RO": .roRo
            case "ru_RU": .ruRu
            case "rw_RW": .rwRw
            case "sa_IN": .saIn
            case "sc_IT": .scIt
            case "sd_PK": .sdPk
            case "se_NO": .seNo
            case "sg_CF": .sgCf
            case "si_LK": .siLk
            case "sk_SK": .skSk
            case "sl_SI": .slSi
            case "sm_WS": .smWs
            case "sn_ZW": .snZw
            case "so_SO": .soSo
            case "sq_AL": .sqAl
            case "sr_RS": .srRs
            case "ss_SZ": .ssSz
            case "st_LS": .stLs
            case "su_ID": .suId
            case "sv_SE": .svSe
            case "sw_TZ": .swTz
            case "ta_IN": .taIn
            case "te_IN": .teIn
            case "tg_TJ": .tgTj
            case "th_TH": .thTh
            case "ti_ET": .tiEt
            case "tk_TM": .tkTm
            case "tl_PH": .tlPh
            case "tn_BW": .tnBw
            case "to_TO": .toTo
            case "tr_TR": .trTr
            case "ts_ZA": .tsZa
            case "tt_RU": .ttRu
            case "tw_GH": .twGh
            case "ty_PF": .tyPf
            case "ug_CN": .ugCn
            case "uk_UA": .ukUa
            case "ur_PK": .urPk
            case "uz_UZ": .uzUz
            case "ve_ZA": .veZa
            case "vi_VN": .viVn
            case "vo_INT": .voInt
            case "wa_BE": .waBe
            case "wo_SN": .woSn
            case "xh_ZA": .xhZa
            case "yi_IL": .yiIl
            case "yo_NG": .yoNg
            case "za_CN": .zaCn
            case "zh_CN": .zhCn
            case "zu_ZA": .zuZa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aaEt: "aa_ET"
        case .abGe: "ab_GE"
        case .aeInt: "ae_INT"
        case .afZa: "af_ZA"
        case .akGh: "ak_GH"
        case .amEt: "am_ET"
        case .anEs: "an_ES"
        case .arAe: "ar_AE"
        case .asIn: "as_IN"
        case .avRu: "av_RU"
        case .ayBo: "ay_BO"
        case .azAz: "az_AZ"
        case .baRu: "ba_RU"
        case .beBy: "be_BY"
        case .bgBg: "bg_BG"
        case .bhIn: "bh_IN"
        case .biVu: "bi_VU"
        case .bmMl: "bm_ML"
        case .bnBd: "bn_BD"
        case .boCn: "bo_CN"
        case .brFr: "br_FR"
        case .bsBa: "bs_BA"
        case .caEs: "ca_ES"
        case .ceRu: "ce_RU"
        case .chGu: "ch_GU"
        case .coFr: "co_FR"
        case .crCa: "cr_CA"
        case .csCz: "cs_CZ"
        case .cuInt: "cu_INT"
        case .cvRu: "cv_RU"
        case .cyGb: "cy_GB"
        case .daDk: "da_DK"
        case .deDe: "de_DE"
        case .dvMv: "dv_MV"
        case .dzBt: "dz_BT"
        case .eeGh: "ee_GH"
        case .elGr: "el_GR"
        case .enUs: "en_US"
        case .eoInt: "eo_INT"
        case .esEs: "es_ES"
        case .etEe: "et_EE"
        case .euEs: "eu_ES"
        case .faIr: "fa_IR"
        case .ffSn: "ff_SN"
        case .fiFi: "fi_FI"
        case .fjFj: "fj_FJ"
        case .foFo: "fo_FO"
        case .frFr: "fr_FR"
        case .fyNl: "fy_NL"
        case .gaIe: "ga_IE"
        case .gdGb: "gd_GB"
        case .glEs: "gl_ES"
        case .gnPy: "gn_PY"
        case .guIn: "gu_IN"
        case .gvIm: "gv_IM"
        case .haNg: "ha_NG"
        case .heIl: "he_IL"
        case .hiIn: "hi_IN"
        case .hoPg: "ho_PG"
        case .hrHr: "hr_HR"
        case .htHt: "ht_HT"
        case .huHu: "hu_HU"
        case .hyAm: "hy_AM"
        case .hzNa: "hz_NA"
        case .iaInt: "ia_INT"
        case .idId: "id_ID"
        case .ieInt: "ie_INT"
        case .igNg: "ig_NG"
        case .iiCn: "ii_CN"
        case .ikUs: "ik_US"
        case .ioInt: "io_INT"
        case .isIs: "is_IS"
        case .itIt: "it_IT"
        case .iuCa: "iu_CA"
        case .iwIl: "iw_IL"
        case .jaJp: "ja_JP"
        case .jiIl: "ji_IL"
        case .jvId: "jv_ID"
        case .kaGe: "ka_GE"
        case .kgCd: "kg_CD"
        case .kiKe: "ki_KE"
        case .kjNa: "kj_NA"
        case .kkKz: "kk_KZ"
        case .klGl: "kl_GL"
        case .kmKh: "km_KH"
        case .knIn: "kn_IN"
        case .koKr: "ko_KR"
        case .krNg: "kr_NG"
        case .ksIn: "ks_IN"
        case .kuTr: "ku_TR"
        case .kvRu: "kv_RU"
        case .kwGb: "kw_GB"
        case .kyKg: "ky_KG"
        case .laVa: "la_VA"
        case .lbLu: "lb_LU"
        case .lgUg: "lg_UG"
        case .liNl: "li_NL"
        case .lnCd: "ln_CD"
        case .loLa: "lo_LA"
        case .ltLt: "lt_LT"
        case .luCd: "lu_CD"
        case .lvLv: "lv_LV"
        case .mgMg: "mg_MG"
        case .mhMh: "mh_MH"
        case .miNz: "mi_NZ"
        case .mkMk: "mk_MK"
        case .mlIn: "ml_IN"
        case .mnMn: "mn_MN"
        case .moMd: "mo_MD"
        case .mrIn: "mr_IN"
        case .msMy: "ms_MY"
        case .mtMt: "mt_MT"
        case .myMm: "my_MM"
        case .naNr: "na_NR"
        case .nbNo: "nb_NO"
        case .ndZw: "nd_ZW"
        case .neNp: "ne_NP"
        case .ngNa: "ng_NA"
        case .nlNl: "nl_NL"
        case .nnNo: "nn_NO"
        case .noNo: "no_NO"
        case .nrZa: "nr_ZA"
        case .nvUs: "nv_US"
        case .nyMw: "ny_MW"
        case .ocFr: "oc_FR"
        case .ojCa: "oj_CA"
        case .omEt: "om_ET"
        case .orIn: "or_IN"
        case .osRu: "os_RU"
        case .paIn: "pa_IN"
        case .piIn: "pi_IN"
        case .plPl: "pl_PL"
        case .psAf: "ps_AF"
        case .ptPt: "pt_PT"
        case .quPe: "qu_PE"
        case .rmCh: "rm_CH"
        case .rnBi: "rn_BI"
        case .roRo: "ro_RO"
        case .ruRu: "ru_RU"
        case .rwRw: "rw_RW"
        case .saIn: "sa_IN"
        case .scIt: "sc_IT"
        case .sdPk: "sd_PK"
        case .seNo: "se_NO"
        case .sgCf: "sg_CF"
        case .siLk: "si_LK"
        case .skSk: "sk_SK"
        case .slSi: "sl_SI"
        case .smWs: "sm_WS"
        case .snZw: "sn_ZW"
        case .soSo: "so_SO"
        case .sqAl: "sq_AL"
        case .srRs: "sr_RS"
        case .ssSz: "ss_SZ"
        case .stLs: "st_LS"
        case .suId: "su_ID"
        case .svSe: "sv_SE"
        case .swTz: "sw_TZ"
        case .taIn: "ta_IN"
        case .teIn: "te_IN"
        case .tgTj: "tg_TJ"
        case .thTh: "th_TH"
        case .tiEt: "ti_ET"
        case .tkTm: "tk_TM"
        case .tlPh: "tl_PH"
        case .tnBw: "tn_BW"
        case .toTo: "to_TO"
        case .trTr: "tr_TR"
        case .tsZa: "ts_ZA"
        case .ttRu: "tt_RU"
        case .twGh: "tw_GH"
        case .tyPf: "ty_PF"
        case .ugCn: "ug_CN"
        case .ukUa: "uk_UA"
        case .urPk: "ur_PK"
        case .uzUz: "uz_UZ"
        case .veZa: "ve_ZA"
        case .viVn: "vi_VN"
        case .voInt: "vo_INT"
        case .waBe: "wa_BE"
        case .woSn: "wo_SN"
        case .xhZa: "xh_ZA"
        case .yiIl: "yi_IL"
        case .yoNg: "yo_NG"
        case .zaCn: "za_CN"
        case .zhCn: "zh_CN"
        case .zuZa: "zu_ZA"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.OptimizationGoalKpi {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLICK_THROUGH_RATE": .clickThroughRate
            case "DETAIL_PAGE_VIEW_RATE": .detailPageViewRate
            case "PURCHASE_RATE": .purchaseRate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clickThroughRate: "CLICK_THROUGH_RATE"
        case .detailPageViewRate: "DETAIL_PAGE_VIEW_RATE"
        case .purchaseRate: "PURCHASE_RATE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.RecAdVariations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD_TO_CART": .addToCart
            case "COUPON": .coupon
            case "CUSTOMER_REVIEWS": .customerReviews
            case "SHOP_NOW": .shopNow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addToCart: "ADD_TO_CART"
        case .coupon: "COUPON"
        case .customerReviews: "CUSTOMER_REVIEWS"
        case .shopNow: "SHOP_NOW"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.ResponsiveSizingBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ENABLED": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .enabled: "ENABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings.SupportedThirdPartySellers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings {
    public enum InventoryTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case display
        case native
        case other(String)
    }
}

extension Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aaEt
        case abGe
        case aeInt
        case afZa
        case akGh
        case amEt
        case anEs
        case arAe
        case asIn
        case avRu
        case ayBo
        case azAz
        case baRu
        case beBy
        case bgBg
        case bhIn
        case biVu
        case bmMl
        case bnBd
        case boCn
        case brFr
        case bsBa
        case caEs
        case ceRu
        case chGu
        case coFr
        case crCa
        case csCz
        case cuInt
        case cvRu
        case cyGb
        case daDk
        case deDe
        case dvMv
        case dzBt
        case eeGh
        case elGr
        case enUs
        case eoInt
        case esEs
        case etEe
        case euEs
        case faIr
        case ffSn
        case fiFi
        case fjFj
        case foFo
        case frFr
        case fyNl
        case gaIe
        case gdGb
        case glEs
        case gnPy
        case guIn
        case gvIm
        case haNg
        case heIl
        case hiIn
        case hoPg
        case hrHr
        case htHt
        case huHu
        case hyAm
        case hzNa
        case iaInt
        case idId
        case ieInt
        case igNg
        case iiCn
        case ikUs
        case ioInt
        case isIs
        case itIt
        case iuCa
        case iwIl
        case jaJp
        case jiIl
        case jvId
        case kaGe
        case kgCd
        case kiKe
        case kjNa
        case kkKz
        case klGl
        case kmKh
        case knIn
        case koKr
        case krNg
        case ksIn
        case kuTr
        case kvRu
        case kwGb
        case kyKg
        case laVa
        case lbLu
        case lgUg
        case liNl
        case lnCd
        case loLa
        case ltLt
        case luCd
        case lvLv
        case mgMg
        case mhMh
        case miNz
        case mkMk
        case mlIn
        case mnMn
        case moMd
        case mrIn
        case msMy
        case mtMt
        case myMm
        case naNr
        case nbNo
        case ndZw
        case neNp
        case ngNa
        case nlNl
        case nnNo
        case noNo
        case nrZa
        case nvUs
        case nyMw
        case ocFr
        case ojCa
        case omEt
        case orIn
        case osRu
        case paIn
        case piIn
        case plPl
        case psAf
        case ptPt
        case quPe
        case rmCh
        case rnBi
        case roRo
        case ruRu
        case rwRw
        case saIn
        case scIt
        case sdPk
        case seNo
        case sgCf
        case siLk
        case skSk
        case slSi
        case smWs
        case snZw
        case soSo
        case sqAl
        case srRs
        case ssSz
        case stLs
        case suId
        case svSe
        case swTz
        case taIn
        case teIn
        case tgTj
        case thTh
        case tiEt
        case tkTm
        case tlPh
        case tnBw
        case toTo
        case trTr
        case tsZa
        case ttRu
        case twGh
        case tyPf
        case ugCn
        case ukUa
        case urPk
        case uzUz
        case veZa
        case viVn
        case voInt
        case waBe
        case woSn
        case xhZa
        case yiIl
        case yoNg
        case zaCn
        case zhCn
        case zuZa
        case other(String)
    }
}

extension Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings {
    public enum OptimizationGoalKpi: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clickThroughRate
        case detailPageViewRate
        case purchaseRate
        case other(String)
    }
}

extension Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings {
    public enum RecAdVariations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addToCart
        case coupon
        case customerReviews
        case shopNow
        case other(String)
    }
}

extension Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings {
    public enum ResponsiveSizingBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension Amazon.Ads.DSP.UpdateResponsiveEcommerceSettings {
    public enum SupportedThirdPartySellers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case other(String)
    }
}

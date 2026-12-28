public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum UpdateIndexValues: Hashable, Sendable, JSON.Coded {
        indirect case directIndexValues(Amazon.Ads.DSP.UpdateIndexValues.DirectIndexValues)
        indirect case constituentIndexValues(Amazon.Ads.DSP.UpdateIndexValues.ConstituentIndexValues)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.UpdateIndexValues {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["directIndexValues"]) { return .directIndexValues(try Amazon.Ads.DSP.UpdateIndexValues.DirectIndexValues.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["constituentIndexValues"]) {
                    return .constituentIndexValues(try Amazon.Ads.DSP.UpdateIndexValues.ConstituentIndexValues.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directIndexValues(let value): try Amazon.Ads.DSP.UpdateIndexValues.DirectIndexValues.coder.json(value)
                case .constituentIndexValues(let value): try Amazon.Ads.DSP.UpdateIndexValues.ConstituentIndexValues.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.UpdateIndexValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectIndexValues: Hashable, Sendable, JSON.Coded {
        @Named("directIndexValues")
        public var directIndexValues: Amazon.Ads.DSP.UpdateDirectIndexValues

        public init(directIndexValues: Amazon.Ads.DSP.UpdateDirectIndexValues) {
            self.directIndexValues = directIndexValues
        }
    }
}

extension Amazon.Ads.DSP.UpdateIndexValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConstituentIndexValues: Hashable, Sendable, JSON.Coded {
        @Named("constituentIndexValues")
        public var constituentIndexValues: Amazon.Ads.DSP.UpdateConstituentIndexValues

        public init(constituentIndexValues: Amazon.Ads.DSP.UpdateConstituentIndexValues) {
            self.constituentIndexValues = constituentIndexValues
        }
    }
}

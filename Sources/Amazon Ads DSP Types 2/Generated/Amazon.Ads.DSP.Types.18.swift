public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum IndexValues: Hashable, Sendable, JSON.Coded {
        indirect case constituentIndexValues(Amazon.Ads.DSP.IndexValues.ConstituentIndexValues)
        indirect case directIndexValues(Amazon.Ads.DSP.IndexValues.DirectIndexValues)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.IndexValues {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["constituentIndexValues"]) {
                    return .constituentIndexValues(try Amazon.Ads.DSP.IndexValues.ConstituentIndexValues.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["directIndexValues"]) { return .directIndexValues(try Amazon.Ads.DSP.IndexValues.DirectIndexValues.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .constituentIndexValues(let value): try Amazon.Ads.DSP.IndexValues.ConstituentIndexValues.coder.json(value)
                case .directIndexValues(let value): try Amazon.Ads.DSP.IndexValues.DirectIndexValues.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.IndexValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConstituentIndexValues: Hashable, Sendable, JSON.Coded {
        @Named("constituentIndexValues")
        public var constituentIndexValues: Amazon.Ads.DSP.ConstituentIndexValues

        public init(constituentIndexValues: Amazon.Ads.DSP.ConstituentIndexValues) {
            self.constituentIndexValues = constituentIndexValues
        }
    }
}

extension Amazon.Ads.DSP.IndexValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectIndexValues: Hashable, Sendable, JSON.Coded {
        @Named("directIndexValues")
        public var directIndexValues: Amazon.Ads.DSP.DirectIndexValues

        public init(directIndexValues: Amazon.Ads.DSP.DirectIndexValues) {
            self.directIndexValues = directIndexValues
        }
    }
}

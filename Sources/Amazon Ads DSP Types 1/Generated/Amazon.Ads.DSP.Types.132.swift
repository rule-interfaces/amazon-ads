import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFormatProperties: Hashable, Sendable, JSON.Coded {
        @Named("applyBorder")
        public var applyBorder: Bool?

        public init(applyBorder: Bool? = nil) {
            self.applyBorder = applyBorder
        }
    }
}

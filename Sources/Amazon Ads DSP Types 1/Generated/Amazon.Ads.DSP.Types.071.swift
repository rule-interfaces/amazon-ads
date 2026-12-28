import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateContentCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("contentCategoryId")
        public var contentCategoryId: String

        public init(contentCategoryId: String) {
            self.contentCategoryId = contentCategoryId
        }
    }
}

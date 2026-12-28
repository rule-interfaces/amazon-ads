import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePromptExtension: Hashable, Sendable, JSON.Coded {
        @Named("promptText")
        public var promptText: String

        public init(promptText: String) {
            self.promptText = promptText
        }
    }
}

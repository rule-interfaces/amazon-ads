#if Generator
    import OpenAPI_Interface_Command
    import Testing

    @Suite struct `Amazon.Ads.Description Tests` {}

    extension `Amazon.Ads.Description Tests` {
        @Test(arguments: [
            ("sp", "Sponsored Products"), ("sb", "Sponsored Brands"), ("spglobal", "Sponsored Products Global"), ("dsp", "DSP"),
        ])
        func `every operation of a description is in the module of its own product`(file: String, product: String) async throws {
            var coverage = OpenAPI.Generator.Command.Coverage(
                places: .init(description: "Tests/Fixtures/unified-api-\(file).json", profile: "Tests/Fixtures/\(file)/profile.json"),
                sources: "Sources/Amazon Ads \(product)"
            )
            try await coverage.run()
        }
    }
#endif

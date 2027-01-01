#if Generator
    import OpenAPI_Interface_Command
    import Testing

    @Suite struct `Amazon.Ads.Description Tests` {}

    extension `Amazon.Ads.Description Tests` {
        @Test(arguments: [
            ("sp", "Sponsored Products"), ("sb", "Sponsored Brands"), ("spglobal", "Sponsored Products Global"), ("dsp", "DSP"),
        ])
        func `every operation of a description is in the module of its own product`(file: String, product: String) async throws {
            let root = String(#filePath.dropLast("Tests/Amazon Ads Tests/Amazon.Ads.Description Tests.swift".count))
            var coverage = OpenAPI.Generator.Command.Coverage(
                places: .init(description: "\(root)Tests/Fixtures/unified-api-\(file).json", profile: "\(root)Tests/Fixtures/profile\(file == "sp" ? "" : "-\(file)").json"),
                sources: "\(root)Sources/Amazon Ads \(product)"
            )
            try await coverage.run()
        }
    }
#endif

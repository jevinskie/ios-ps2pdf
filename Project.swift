import ProjectDescription

let project = Project(
    name: "ps2pdf",
    targets: [
        .target(
            name: "ps2pdf",
            destinations: [.iPhone, .iPad, .macCatalyst],
            product: .app,
            bundleId: "vin.je.ps2pdf",
            deploymentTargets: .iOS("18.5"),
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                    "UISupportsDocumentBrowser": true,
                    "LSSupportsOpeningDocumentsInPlace": true,
                    "UIFileSharingEnabled": true,
                    "CFBundleDocumentTypes": [
                        "LSHandlerRank": "Alternative",
                        "CFBundleTypeExtensions": ["ps"],
                        "CFBundleTypeMIMETypes": ["application/postscript"],
                        "CFBundleTypeRole": "Viewer",
                        "UTTypeIdentifier": "com.adobe.postscript",
                    ],
                    "UTImportedTypeDeclarations": [
                        [
                            "UTTypeConformsTo": [
                                "public.data",
                                "publix.composite-content",
                            ],
                            "UTTypeDescription": "PostScript",
                            "UTTypeIdentifier": "com.adobe.postscript",
                            "UTTypeTagSpecification": [
                                "public.filename-extension": "ps",
                                "public.mime-type": "application/postscript",
                            ],
                        ],
                    ],
                ],
            ),
            sources: ["ps2pdf/Sources/**"],
            resources: ["ps2pdf/Resources/**"],
            dependencies: [
                .sdk(name: "PDFKit", type: .framework),
                .sdk(name: "UniformTypeIdentifiers", type: .framework)
            ],
            settings: .settings(
                base: [
                    "DEVELOPMENT_TEAM": "ZK96P738ZR",
                    "CODE_SIGN_STYLE": "Automatic",
                ],
            ),
        ),
        .target(
            name: "ps2pdfTests",
            destinations: [.iPhone, .iPad, .macCatalyst],
            product: .unitTests,
            bundleId: "vin.je.ps2pdfTests",
            deploymentTargets: .iOS("18.5"),
            infoPlist: .default,
            sources: ["ps2pdf/Tests/**"],
            resources: [],
            dependencies: [.target(name: "ps2pdf")]
        ),
    ]
)

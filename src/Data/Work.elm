module Data.Work exposing
    ( WorkData
    , WorkItemData
    , initWorkData
    )

import Data.Section exposing (SectionData)
import MarkedString exposing (MarkedString, markedString)


type alias WorkData =
    SectionData
        { portfolioItems : List WorkItemData
        , portfolioLargeItems : List WorkItemData
        , portfolioSmallItems : List WorkItemData
        , resumeItems : List WorkItemData
        }


type alias WorkItemData =
    { name : String
    , portfolioDuration : String
    , resumeTitle : String
    , resumePeriod : String
    , portfolioSkills : List String
    , resumePoints : List MarkedString
    , detailsIntro : MarkedString
    , detailsPoints : List MarkedString
    }


initWorkData : WorkData
initWorkData =
    let
        inventoryflow =
            WorkItemData
                "InventoryFlow"
                "Oct to Dec 2026 (contract)"
                "Software Engineer (Contract)"
                "October 2026 – December 2026"
                [ "Rust / DuckDB / TypeScript"
                , "data pipelines / performance"
                ]
                [ markedString "Building data ingestion and normalization across dozens of suppliers and millions of parts (`Rust`, `DuckDB`)"
                , markedString "Managing catalog build performance and architecture via DAG parallelism and streaming execution"
                , markedString "Shipping data improvements end-to-end across `TypeScript` storefronts and eBay listings"
                ]
                (markedString "I’m a contract software engineer at InventoryFlow, working on the data pipeline that powersports dealers use to host high quality eBay listings and online storefronts.")
                [ markedString "I’m building data ingestion and normalization across dozens of suppliers and millions of parts, with `Rust` and DuckDB"
                , markedString "I manage data catalog build performance and architecture by leveraging DAG parallelism and streaming execution"
                , markedString "I ship data improvements end-to-end through `TypeScript` storefront, eBay listing, and DuckDB server updates"
                ]

        nobie =
            WorkItemData
                "Nobie"
                "1.5 years"
                "Founding Software Engineer"
                "May 2025 – October 2026"
                [ "Rust / TypeScript / GPUI / wgpu"
                , "Buck2 / Nix / Kubernetes"
                , "rendering / build systems / dev tooling"
                ]
                [ markedString "Built cell-based Excel-parity spreadsheet rendering in `Rust` (`wgpu`), covering styles, text, and PDF printing"
                , markedString "Developed Excel add-in systems in `TypeScript` and `Rust`: server sync, Office.js, AI agent harness, time travel"
                , markedString "Migrated `Cargo` to `Buck2` and operated GCP/`Kubernetes` remote builds (`Buildkite`, `Buildbarn`, `Git` mirror)"
                , markedString "Scaled test infra: massive spreadsheet corpus, CAS-backed snapshot tests, and scripted system tests"
                , markedString "Built internal dev-agent systems and skills for `testing`, PR delivery, Sentry triage, and Windows Excel COM"
                ]
                (markedString "I was a founding software engineer at Nobie, building an AI-ready spreadsheet engine in `Rust` across a series of product pivots—from an Excel add-in to web to a native GPU-accelerated desktop app.")
                [ markedString "I built cell-based Excel-parity spreadsheet rendering in `Rust` (`wgpu`), covering styles, text, and PDF printing"
                , markedString "I developed core Excel add-in systems in `TypeScript` and `Rust`: server sync, Office.js read/write integration, `AI` agent harness, and history time travel"
                , markedString "I migrated local and CI builds from Cargo to `Buck2`, boosting multi-workspace dev speed and PR check velocity using remote build execution"
                , markedString "I built and operated GCP/`Kubernetes` CI and remote builds with Buildkite, bespoke-optimized Buildbarn, and an in-cluster `Git` mirror"
                , markedString "I scaled test infrastructure across a massive spreadsheet corpus, CAS-backed visual/formula snapshot tests, and scripted system-level tests"
                , markedString "I built internal dev-agent systems and skills for `testing`, PR delivery, Sentry triage, and Windows VM Excel COM usage"
                ]

        census =
            WorkItemData
                "Census"
                "2 years"
                "Senior Software Engineer"
                "February 2023 – May 2025"
                [ "TypeScript / Vue / Ruby on Rails"
                , "PostgreSQL / AWS / Datadog"
                , "dev stack / performance / DX"
                ]
                [ markedString "Delivered full-stack Reverse ETL features and integrations in `TypeScript`, `Vue`, and `Ruby on Rails`"
                , markedString "Built a `Liquid` templating system for safely and easily populating `YAML` with complex customer data"
                , markedString "Replaced blue/green Rails assets with `CloudFront` and led modernization (strict `TypeScript`, `Vue` 2 → 3)"
                , markedString "Improved performance and reliability by eliminating Rails `N+1` queries masked by brittle `Redis` caching"
                ]
                (markedString "I worked at Census for two years as a full-stack product engineer on a Reverse ETL and data activation platform, while leading several internal dev stack, deployment, and reliability initiatives.")
                [ markedString "I delivered full-stack Reverse ETL features across syncs, connectors, and datasets in `TypeScript`, `Vue`, and `Ruby on Rails`"
                , markedString "I implemented a public-source demo site with Next.js that helped win API customer deals"
                , markedString "I built a Liquid templating system for safely and easily populating YAML with complex customer data"
                , markedString "I fixed a defective blue/green Rails-hosted frontend asset setup by switching continuous deployment to persistent assets on CloudFront"
                , markedString "I improved performance and reliability by eliminating Rails N+1 queries that were masked by brittle `Redis` caching"
                , markedString "I led frontend stack modernization: Webpack to Vite, incremental import-DAG-based strict `TypeScript`, and `Vue` 2 to 3"
                ]

        meya =
            WorkItemData
                "Meya"
                "4 years"
                "Software Engineer"
                "May 2018 – November 2022"
                [ "Python / Django / TypeScript / React"
                , "Kubernetes / PostgreSQL / Redis / GCP"
                , "system architecture / product thinking / shipping"
                ]
                [ markedString "Co-designed a multi-tenant, `event-oriented` AI chatbot platform (`Python`, `Redis`, `Postgres`, `K8s`, `GCP`)"
                , markedString "Built our workflow DSL (`type checks`, `tail calls`), `React`/`TypeScript` and `Flutter` SDKs, CLI, and flow editor"
                , markedString "Cut latency via `profiling` and a `Lucene`-to-`SQL` compiler; led `code reviews`, `unit tests`, `CI/CD`, and `monitoring`"
                ]
                (markedString "I was a member of the team at Meya for more than 4 years, working on an `AI` chatbot platform that customers used to build and launch great customer support.")
                [ markedString "I co-designed a new architecture for our platform, with `scale`, `security`, and `event streams` at the core"
                , markedString "I worked on implementing our back-end using `Python`, `WebSockets`, `Redis`, `PostgreSQL`, `Kubernetes`, and `Google Cloud Platform`"
                , markedString "I created and maintained our chat UI SDKs for web (`React`, `TypeScript`) and mobile (Flutter)"
                , markedString "Experience in `domain-specific languages`: I built the 2nd-generation parser, engine, and static checks for our custom workflow language"
                , markedString "I helped improve our QC processes: code review, unit `testing`, `continuous integration & deployment`, staging releases, checklists, and `monitoring`"
                , markedString "I directly supported customers via Slack chat, async video clips, `log tracing`, `debugging`, and pair programming"
                ]

        sonova =
            WorkItemData
                "Sonova"
                "8 years"
                "Software Developer, Senior Software Developer"
                "December 2009 – January 2018"
                [ "C# / SQL"
                ]
                [ markedString "Developed `C#` hearing instrument manufacturing software, built with extensive HW-mocked automated `tests`"
                , markedString "Used `SQL` daily for prod data analysis, built internal dev/QA tools, coordinated releases, and mentored peers"
                ]
                (markedString "I worked with my team at Sonova for 8 years, `making` hearing instrument manufacturing software.")
                [ markedString "I used `C#` for software implementation and maintenance, and `SQL` + Excel for `analyzing` data"
                , markedString "I mitigated bugs using integration `testing`, actively listening, and thoroughly `learning` business/software systems"
                , markedString "I built a hybrid HTML and `C#` desktop application to replace a paper-based inspection process"
                , markedString "I followed test-driven development to build a test run comparison tool that saved weeks of manual effort"
                , markedString "Also: negotiating solutions, documenting technical requirements, `coordinating` development cycles, `improving` team processes, mentoring and `teaching` peers"
                ]

        nexj =
            WorkItemData
                "NexJ Systems"
                "8 months (internship)"
                "Developer, Application Developer"
                "internship, 2008"
                [ "Java / Scheme"
                ]
                [ markedString "Wrote tests, fixed CRM bugs in Scheme"
                , markedString "Pair programmed to find and fix bugs"
                , markedString "Simplified WiX installer using Java"
                , markedString "Tested Windows Installers"
                ]
                (markedString "My final internship was with teams at NexJ Systems, `making` customer relationship management software:")
                [ markedString "I used Java for `improving` an Ant + WiX installer build system"
                , markedString "I investigated and fixed client-critical bugs in Scheme"
                , markedString "I did business logic unit `testing` in Scheme"
                ]

        coreworx =
            WorkItemData
                "Coreworx"
                "8 months (internship)"
                "Software Developer"
                "internship, 2006–2007"
                [ "C# / SQL"
                ]
                [ markedString "Automated database migration via `SQL`"
                , markedString "Tested an ASP.NET DMS application"
                , markedString "Developed DMS personalization in `C#`"
                , markedString "Learned the keys to effective bug reporting"
                ]
                (markedString "I interned with the team at Coreworx, `making` an ASP.NET document management system:")
                [ markedString "I helped develop a personalization system in `C#`"
                , markedString "I automated an Oracle database migration via `SQL`"
                , markedString "I ran manual regression tests, `learning` the fundamentals of good bug reporting"
                ]

        lsi =
            WorkItemData
                "LSI Logic"
                "8 months (internship)"
                "Software Engineer"
                "internship, 2005–2006"
                [ "C / C++"
                ]
                [ markedString "Created a DSP log analysis tool in C++"
                , markedString "Implemented 'video debugger' features in C"
                , markedString "Fixed H.264 video decoder bugs in C"
                ]
                (markedString "My first internship was with the team at LSI Logic, `making` H.264 video decoders and encoders:")
                [ markedString "I began by reading the H.264 spec, `learning` how video encoding works"
                , markedString "I fixed video decoder bugs in C"
                , markedString "I implemented video debugger features in C"
                , markedString "I created an internal tool for analyzing the logs of a digital-signal-processor pipeline simulation in C++"
                ]

        portfolioLargeItems =
            [ inventoryflow
            , nobie
            , census
            , meya
            ]

        portfolioSmallItems =
            [ sonova
            , nexj
            , coreworx
            , lsi
            ]
    in
    { id = "work"
    , name = "Work history"
    , portfolioIconBackground = .calendar
    , detailsNoun = "team"
    , portfolioItems = portfolioLargeItems ++ portfolioSmallItems
    , portfolioLargeItems = portfolioLargeItems
    , portfolioSmallItems = portfolioSmallItems
    , resumeItems =
        [ inventoryflow
        , nobie
        , census
        , meya
        , sonova
        ]
    }

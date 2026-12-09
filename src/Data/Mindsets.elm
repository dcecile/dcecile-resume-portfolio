module Data.Mindsets exposing
    ( MindsetsData
    , MindsetsItemData
    , initMindsetsData
    )

import Data.Section exposing (SectionData)
import MarkedString exposing (MarkedString, markedString)


type alias MindsetsData =
    SectionData
        { making : MindsetsItemData
        , learning : MindsetsItemData
        , teaching : MindsetsItemData
        , analyzing : MindsetsItemData
        , coordinating : MindsetsItemData
        , improving : MindsetsItemData
        , items : List MindsetsItemData
        }


type alias MindsetsItemData =
    { name : String
    , detailsIntro : MarkedString
    , detailsPoints : List MarkedString
    }


initMindsetsData : MindsetsData
initMindsetsData =
    let
        making =
            MindsetsItemData
                "making"
                (markedString "I’m in software because I like turning rough ideas into working systems:")
                [ markedString "At `InventoryFlow`, I’m building data ingestion and normalization in `Rust` across dozens of suppliers and millions of parts"
                , markedString "At `Nobie`, I built cell-based Excel-parity spreadsheet rendering (`wgpu`) and PDF printing in `Rust`, plus core Excel add-in systems"
                , markedString "At `Census`, I delivered full-stack Reverse ETL features in `TypeScript`, `Vue`, and `Ruby on Rails`, plus a Next.js demo site that helped win deals"
                , markedString "At `Meya` and `Sonova`, I built a multi-tenant `AI` chatbot platform (`Python`/`TypeScript`) and `C#` hearing instrument manufacturing software"
                , markedString "In `Pentagram`, `Off-Grid Orcs`, and `My Portfolio and Resume`, I build personal software from programming languages to games and animated `SVG`s"
                ]

        learning =
            MindsetsItemData
                "learning"
                (markedString "I treat picking up unfamiliar stacks and domains as part of the job:")
                [ markedString "At `InventoryFlow`, I ramped up on data pipeline design and powersports-domain data quality assessment"
                , markedString "At `Nobie`, I went deep on `Rust` rendering (`wgpu`), `Buck2`, `Nix`, and remote build execution on `Kubernetes`"
                , markedString "At `Census`, I picked up `Ruby on Rails` and `Vue` while leading frontend modernization across a large codebase"
                , markedString "At `Meya`, I took web development skills to a large-scale SaaS platform on `Google Cloud Platform`"
                , markedString "At `Sonova`, I learned effective communication across a large, geographically-distributed organization"
                ]

        teaching =
            MindsetsItemData
                "teaching"
                (markedString "I help teammates ramp up by breaking complex systems down into clear, actionable pieces:")
                [ markedString "At `Census`, I introduced `Vue` 3 best practices to developers across the company, and mentored teammates through consistent architecture and code review"
                , markedString "At `Meya`, I onboarded external developers to our `React` and Flutter chat SDKs"
                , markedString "At `Sonova`, I used business and system context to help teammates avoid bugs, write better `testing`, and improve `C#` maintainability"
                , markedString "At `NexJ Systems`, I used bugfix pair programming to walk my partner through root causes and effects"
                , markedString "As a volunteer makerspace assistant, I taught kids the skills needed to complete each maker activity"
                ]

        analyzing =
            MindsetsItemData
                "analyzing"
                (markedString "When questions can’t be answered by reading code alone, I turn to data and query plans:")
                [ markedString "At `InventoryFlow`, I use `AI` and internal reporting dashboards to explore DuckDB catalog data, assess data quality, and debug dataset anomalies"
                , markedString "At `Census`, I analyzed `PostgreSQL` query plans to eliminate `Ruby on Rails` N+1 bottlenecks masked by brittle `Redis` caching"
                , markedString "At `Sonova`, I paired `SQL` and Excel to investigate firmware bugs, weigh software solutions against manual workarounds, and share concise summaries"
                , markedString "At `Sonova`, I built internal reporting tools and expanded `testing` coverage using real-world production cases"
                ]

        coordinating =
            MindsetsItemData
                "coordinating"
                (markedString "I keep cross-team work moving by aligning scope, documenting decisions, and tracking timelines clearly:")
                [ markedString "At `Census`, I led cross-team internal initiatives—CloudFront asset migration, Webpack to Vite, and incremental strict `TypeScript` rollout"
                , markedString "At `Sonova`, I coordinated release milestones and patch releases across developers, QA, technical support, and project management"
                , markedString "At `Sonova`, I worked on-site with production managers to negotiate and scope custom manufacturing software solutions"
                , markedString "At `Sonova`, I documented findings, action items, and status in our issue tracker alongside custom timeline reports"
                ]

        improving =
            MindsetsItemData
                "improving"
                (markedString "On any project, I look for high-leverage improvements to build speed, reliability, and team workflow:")
                [ markedString "At `InventoryFlow`, I manage data catalog build performance and architecture using DAG parallelism and streaming execution"
                , markedString "At `Nobie`, I migrated local and CI builds from Cargo to `Buck2` with remote execution and built dev-agent skills for `testing`, PR delivery, and Sentry triage"
                , markedString "At `Census`, I fixed a defective blue/green frontend asset setup with CloudFront and modernized the frontend dev stack (`Vue`, Vite, strict `TypeScript`)"
                , markedString "At `Meya` and `Sonova`, I continuously improved internal developer tools, `continuous integration & deployment`, and development/QA team processes"
                ]
    in
    { id = "mindsets"
    , name = "Mindsets"
    , portfolioIconBackground = .eye
    , detailsNoun = "mindset"
    , making = making
    , learning = learning
    , teaching = teaching
    , analyzing = analyzing
    , coordinating = coordinating
    , improving = improving
    , items =
        [ making
        , learning
        , teaching
        , analyzing
        , coordinating
        , improving
        ]
    }

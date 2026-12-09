module Data.Tech exposing
    ( TechData
    , TechItemData
    , initTechData
    )

import Data.Section exposing (SectionData)
import Data.Visibility exposing (ResumeVariant(..), Visibility, portfolioAndResume, portfolioOnly)
import MarkedString exposing (MarkedString, markedString)


type alias TechData =
    SectionData
        { items : List TechItemData
        , noCapitalizeNames : List String
        }


type alias TechItemData =
    { name : String
    , shortName : Maybe String
    , detailsIntro : MarkedString
    , detailsPoints : List MarkedString
    , visibility : Visibility
    }


initTechData : TechData
initTechData =
    { id = "tech"
    , name = "Tech skills"
    , portfolioIconBackground = .box
    , detailsNoun = "skill"
    , items =
        [ TechItemData
            "AI"
            Nothing
            (markedString "I build conversational and LLM-backed product features, along with the dev-agent tooling and repository environments that make coding agents reliable:")
            [ markedString "At `Nobie`, I helped build an AI agent harness (system prompt, tool calls, compaction, etc.) and read/write integration for our Excel add-in"
            , markedString "At `Nobie`, I built internal dev-agent systems and skills for `testing`, PR delivery, Sentry triage, and Windows VM Excel COM usage"
            , markedString "In `Pentagram`, I’m designing a repository environment—code subordinate to docs, subtractive design, and a repo-local CLI command plane—for human and agent usability"
            , markedString "At `Meya`, I worked on a pre-LLM AI chatbot platform, building deterministic workflow engines and NLU integrations"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "Amazon Web Services"
            (Just "AWS")
            (markedString "I’ve deployed, debugged, and operated production services on AWS across `Census` and `Meya`:")
            [ markedString "At `Census`, I fixed a defective blue/green Rails frontend asset setup by switching continuous deployment to persistent assets on CloudFront"
            , markedString "At `Meya`, I set up a CloudWatch `monitoring` dashboard with custom metrics and alerts, and debugged DynamoDB and ElastiCache (`Redis`) load issues"
            , markedString "At `Meya`, I set up a `Docker`-based `Node.js` ECS service with ALB sticky sessions and tuned EC2 autoscaling rules for cost and low latency"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "Buck2"
            Nothing
            (markedString "At `Nobie`, I migrated local and CI builds from Cargo to Buck2, boosting multi-workspace dev speed and PR check velocity with remote build execution:")
            [ markedString "I built portable `Nix`-backed toolchains and per-worktree Watchman isolation for fast incremental builds"
            , markedString "I built and operated `Google Cloud Platform` / `Kubernetes` remote builds with Buildkite, bespoke-optimized Buildbarn, and an in-cluster `Git` mirror"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "C#"
            Nothing
            (markedString "I used .NET’s C# for over 8 years across `Sonova` and `Coreworx`, working with LINQ, reflection, code generation, and generics:")
            [ markedString "At `Sonova`, I implemented and maintained hearing instrument manufacturing subsystems in C#"
            , markedString "At `Sonova`, I used C# together with `SQL` to create internal tools for `improving` development and QA processes"
            , markedString "At `Sonova`, I used C# async/await and background threads to keep WinForms apps responsive during long-running network and CPU work"
            , markedString "At `Coreworx`, I helped develop personalization features in C# for an ASP.NET document management system"
            ]
            portfolioOnly
        , TechItemData
            "continuous integration & deployment"
            (Just "CI/CD")
            (markedString "I have a strong interest in build systems and continuous integration and deployment:")
            [ markedString "At `Nobie`, I migrated CI to `Buck2` and operated `Google Cloud Platform` / `Kubernetes` remote builds with Buildkite and bespoke-optimized Buildbarn"
            , markedString "At `Census`, I switched frontend `Ruby on Rails` continuous deployment from a defective blue/green setup to persistent assets on `Amazon Web Services` CloudFront"
            , markedString "At `Meya`, I set up continuous deployment with `Kubernetes` rolling upgrades, `React` builds, and `Google Cloud Platform` cloud storage uploads"
            , markedString "Across `Sonova`, `NexJ Systems`, `LSI Logic`, and `My Portfolio and Resume`, I’ve improved build systems and CI workflows for maintainability and turnaround speed"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "CSS"
            Nothing
            (markedString "I use CSS for building web interfaces across product apps and printable layouts:")
            [ markedString "At `Census`, I used Tailwind CSS with `Vue` components across product work"
            , markedString "At `Meya`, I used CSS with `React` to build our chat UI SDK, developer web console, and company website"
            , markedString "At `Sonova`, I used CSS to implement a hybrid HTML desktop app from initial mockups"
            , markedString "In `My Portfolio and Resume` and `Meya`, I used media queries for `responsive design`"
            ]
            (portfolioAndResume [ ElmResume ])
        , TechItemData
            "data analysis"
            Nothing
            (markedString "I use analytical queries and reporting tools for `analyzing` data:")
            [ markedString "At `InventoryFlow`, I use `AI` to help explore DuckDB catalog data"
            , markedString "At `InventoryFlow`, I use internal reporting dashboards to assess data quality and debug dataset anomalies"
            , markedString "At `Sonova`, I paired Excel pivot tables and charts with live `SQL` tables and views to investigate trends and report findings to managers"
            , markedString "At `Sonova`, I imported `SQL` datasets into Power BI for drill-down reporting"
            ]
            portfolioOnly
        , TechItemData
            "debugging"
            Nothing
            (markedString "I debug production, performance, and build issues systematically across distributed systems, data pipelines, and desktop apps:")
            [ markedString "At `InventoryFlow`, I debug dataset anomalies and end-to-end issues across the `Rust` / DuckDB pipeline and `TypeScript` storefront"
            , markedString "At `Nobie`, I debugged Excel parity and performance issues across `Rust` rendering, `Buck2` remote builds, and the Excel add-in"
            , markedString "At `Census`, I tracked down flaky unit tests and `Ruby on Rails` threading and concurrency issues"
            , markedString "At `Meya` and `Sonova`, I debugged production issues using `log tracing` and `data analysis`, and at `LSI Logic` I worked on an H.264 visual debugger"
            ]
            portfolioOnly
        , TechItemData
            "Django"
            Nothing
            (markedString "At `Meya`, our `Python` SaaS business logic ran on Django, which I used daily for over 4 years:")
            [ markedString "I worked on backend features, migrations, and Celery tasks for periodic and delayed jobs"
            , markedString "I used Graphene-Django for `GraphQL` requests and Django REST framework for REST endpoints"
            ]
            portfolioOnly
        , TechItemData
            "Docker"
            Nothing
            (markedString "I use `Linux` Docker images for reproducible backend services and remote build workers:")
            [ markedString "At `Nobie`, I built custom container images for Buildbarn remote-execution workers and an in-cluster `Git` mirror"
            , markedString "At `Meya`, I ran services on `Amazon Web Services` ECS and `Google Cloud Platform` `Kubernetes`"
            , markedString "At `Meya`, I architected our Kaniko image build pipeline inside `Kubernetes` using dynamically generated Dockerfiles and a `Git` init container"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "domain-specific languages"
            (Just "DSLs")
            (markedString "I have experience both using and implementing DSLs:")
            [ markedString "At `Nobie`, I built a TOML DSL for scripting system tests"
            , markedString "At `Census`, I built a Liquid templating system for safely and easily populating YAML with complex customer data"
            , markedString "At `Meya`, I wrote the parser and interpreter for our YAML / Jinja workflow language, including labelled jumps, tail calls, static checks, and encryption filters"
            , markedString "At `NexJ Systems`, I used an in-house Scheme DSL for CRM UI and business logic"
            , markedString "At `Sonova`, I created a `C#` DSL for specifying related test plans tracked in `Git`"
            , markedString "With `My Portfolio and Resume`, I use `Elm` DSLs for writing HTML and `CSS`"
            ]
            portfolioOnly
        , TechItemData
            "Elm"
            Nothing
            (markedString "Elm is a front-end framework and `functional programming` language that I used to build `My Portfolio and Resume`.")
            []
            (portfolioAndResume [ ElmResume ])
        , TechItemData
            "event streams"
            Nothing
            (markedString "At `Meya`, an event-oriented architecture was core to the `scale` and `security` of our v2 platform. We used `Redis` Streams for user events, bot flow calls, and log entries, paired with `WebSockets` for live client updates.")
            []
            portfolioOnly
        , TechItemData
            "functional programming"
            (Just "FP")
            (markedString "I use functional programming patterns to cleanly isolate sub-problems and keep refactors safe:")
            [ markedString "With `Pentagram`, I’m designing a functional programming language that uses postfix dataflow syntax and copy-on-write values"
            , markedString "In `My Portfolio and Resume`, `Elm`’s functional architecture keeps state transitions explicit and easy to refactor"
            , markedString "In `Off-Grid Orcs`, a functional architecture in Scala.js kept new features from breaking existing game state"
            , markedString "At `Sonova` and `NexJ Systems`, I used functional patterns in `C#` and Scheme for unit `testing`"
            ]
            (portfolioAndResume [ GeneralResume, ElmResume, GoResume ])
        , TechItemData
            "Google Cloud Platform"
            (Just "GCP")
            (markedString "I’ve operated production platforms and remote build infrastructure on GCP across `Nobie` and `Meya`:")
            [ markedString "At `Nobie`, I built and operated GCP/`Kubernetes` CI and remote builds with Buildkite, bespoke-optimized Buildbarn, and an in-cluster `Git` mirror"
            , markedString "At `Meya`, I deployed releases to Google `Kubernetes` Engine, debugged workloads with K9s, set up Cloud Storage hosting/uploads, and traced issues in Cloud Logging"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "Git"
            Nothing
            (markedString "Git is my primary version control system across daily development and CI infrastructure:")
            [ markedString "At `Nobie`, I built and operated a basic, shell-based in-cluster `Kubernetes` Git mirror to speed up CI checkouts and remote builds"
            , markedString "At `Meya`, we stored customer code in Git and synced between server, `Python` CLI (pygit2), and web console (isomorphic-git)"
            , markedString "I rely on history annotations, change bisection, and clear commit history for `learning` context and tracking down regressions"
            ]
            portfolioOnly
        , TechItemData
            "GraphQL"
            Nothing
            (markedString "At `Meya`, we used a GraphQL API for web console data access to speed up our dev loop. I worked with the Apollo JavaScript and sgqlc `Python` clients and the Graphene-`Django` and aiohttp-graphql `Python` servers.")
            []
            portfolioOnly
        , TechItemData
            "internationalization & localization"
            (Just "i18n & l10n")
            (markedString "I’ve built localization support and managed multi-language release workflows:")
            [ markedString "At `Meya`, I enabled customers to use gettext in `Python` and our custom YAML language to translate apps hosted in our `Kubernetes` cluster"
            , markedString "At `Sonova`, I converted desktop apps to support translations and coordinated tooling and translator workflows across up to 14 languages"
            ]
            portfolioOnly
        , TechItemData
            "integration"
            Nothing
            (markedString "I have extensive experience building reliable integrations across APIs, vendor systems, and internal tools:")
            [ markedString "At `Nobie`, I built Office.js read/write integration and server sync for our Excel add-in in `TypeScript` and `Rust`"
            , markedString "At `Census`, I delivered Reverse ETL sync and connector features across external warehouses and SaaS destinations"
            , markedString "At `Meya` with `Python`, I integrated our `event streams` with messaging and customer service platforms via REST APIs and webhooks"
            , markedString "At `Sonova` with `C#`, our team integrated libraries and apps from other teams for manufacturing environments"
            , markedString "With `Yomikata` in C++, I integrated the 7-Zip executable over IPC for working with archive files"
            ]
            portfolioOnly
        , TechItemData
            "Kubernetes"
            Nothing
            (markedString "I’ve designed and operated Kubernetes clusters for both multi-tenant SaaS workloads and remote build execution:")
            [ markedString "At `Nobie`, I built and operated `Google Cloud Platform` Kubernetes CI and remote builds with Buildkite, bespoke-optimized Buildbarn, and an in-cluster `Git` mirror"
            , markedString "At `Meya`, I set up a Kaniko `Docker` build pipeline, designed multi-service deployments, and used `Git` init containers for faster live coding"
            , markedString "At `Meya`, I configured RBAC, service accounts, and horizontal pod autoscaling, and debugged clusters with K9s and `log tracing`"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "Linux"
            Nothing
            (markedString "Linux has been my primary development environment since university:")
            [ markedString "I’m comfortable on the command line for `Git`, shell scripting, build toolchains, and system administration"
            , markedString "I troubleshoot Linux issues using system and application logs, man pages, and GDB"
            , markedString "I’ve built cross-platform desktop applications (`Ultra Rainbow Bake Sale` and `Yomikata`) and have extensive experience with Windows as well"
            ]
            (portfolioAndResume [ GeneralResume, GoResume ])
        , TechItemData
            "log tracing"
            Nothing
            (markedString "When an interactive debugger isn’t practical, I trace structured logs and request traces to reconstruct timelines:")
            [ markedString "At `Census`, I set up Datadog distributed tracing and used it to trace requests from frontend to backend"
            , markedString "At `Meya`, I traced logs in `Google Cloud Platform` alongside ad hoc `SQL` queries to investigate customer issues"
            , markedString "At `Sonova`, I correlated logs across multiple manufacturing PCs to resolve production bugs"
            ]
            portfolioOnly
        , TechItemData
            "monitoring"
            Nothing
            (markedString "I use metrics, dashboards, and alerts to verify system health and catch regressions:")
            [ markedString "At `Nobie`, I built dev-agent skills for Sentry triage alongside CI monitoring"
            , markedString "At `Census`, I set up Datadog RUM, distributed tracing, and health dashboards"
            , markedString "At `Meya`, I configured `Amazon Web Services` and `Google Cloud Platform` monitoring and alerts for production systems"
            ]
            portfolioOnly
        , TechItemData
            "Nix"
            Nothing
            (markedString "I use Nix for reproducible developer environments and portable build toolchains:")
            [ markedString "At `Nobie`, I built hermetic Nix toolchains to support `Buck2` remote build execution across macOS and `Linux`"
            , markedString "In `Pentagram`, I use a Nix flake to manage the repository toolchain and dev environment"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "Node.js"
            Nothing
            (markedString "Along with `Python` backends, I’ve used JavaScript and `TypeScript` to write Node.js services:")
            [ markedString "At `Meya`, I set up a Node.js REST endpoint to fetch homepage content from Prismic CMS"
            , markedString "At `Meya`, I implemented a `Docker` Node.js `integration` service for persistent access to a customer service platform"
            ]
            portfolioOnly
        , TechItemData
            "PostgreSQL"
            Nothing
            (markedString "PostgreSQL is my primary relational database, especially for its JSON support and concurrent index updates:")
            [ markedString "At `Census`, I eliminated `Ruby on Rails` N+1 queries (verified via query plans) and enforced zero prod/dev schema diffs in PRs"
            , markedString "At `Meya`, I used ad hoc queries for `debugging` customer issues and built an AST compiler from Lucene syntax to windowed, index-aware PostgreSQL queries in `Python`"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "profiling"
            Nothing
            (markedString "When `improving` performance, I pair benchmarking with profiling:")
            [ markedString "At `InventoryFlow`, I manage catalog build performance in `Rust` and DuckDB through profiling, DAG parallelism, and streaming execution"
            , markedString "At `Meya`, I used SnakeViz source-level profiling for `Python` to target bottlenecks and cut platform latency"
            , markedString "I also use the Chrome DevTools profiler for browser JavaScript and `Node.js`"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "Python"
            Nothing
            (markedString "I’ve used Python extensively for backend services, tooling, and CLI utilities—with a preference for data classes, type annotations, and strict formatting:")
            [ markedString "At `Meya`, I used Python daily for `Kubernetes` services and our `Django` / `GraphQL` backend"
            , markedString "A previous generation of `Pentagram` was written in Python, with type annotations checked using Mypy"
            , markedString "With `bitfontmake`, I used Python with UFO to compile TTF fonts from a custom pixel-based format, deployed as a Flask app"
            ]
            (portfolioAndResume [ GeneralResume, GoResume ])
        , TechItemData
            "Ruby on Rails"
            (Just "Rails")
            (markedString "At `Census`, I worked daily in Ruby on Rails as a full-stack engineer on a Reverse ETL platform:")
            [ markedString "I delivered Reverse ETL features across syncs, connectors, and datasets with Rails, `PostgreSQL`, and `Vue`"
            , markedString "I improved performance and reliability by eliminating Rails N+1 queries masked by brittle `Redis` caching"
            , markedString "I fixed a defective blue/green Rails-hosted frontend asset setup by switching continuous deployment to persistent assets on `Amazon Web Services` CloudFront"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "React"
            Nothing
            (markedString "I’ve built production web apps, SDKs, and developer consoles with React and `functional programming` patterns:")
            [ markedString "At `Census`, I implemented a public-source Next.js demo site that helped win API customer deals"
            , markedString "At `Meya`, I built our chat UI SDK and developer console with React, Framer Motion, Apollo `GraphQL`, Styled Components, and Ant Design"
            , markedString "(I’ve also used `Vue` and `Elm` for HTML frontends)"
            ]
            (portfolioAndResume [ GeneralResume, ElmResume, GoResume ])
        , TechItemData
            "Redis"
            Nothing
            (markedString "The simplicity and power of Redis encouraged us to power `Meya`’s `event streams` with Redis Streams. I also leveraged built-in Lua scripting to implement new atomic operations.")
            []
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "responsive design"
            Nothing
            (markedString "I use responsive design so web interfaces work cleanly across mobile and desktop viewports:")
            [ markedString "I use `CSS` media queries to progressively enable styling for larger screens"
            , markedString "I set up responsive screen and print layouts for `My Portfolio and Resume`"
            ]
            (portfolioAndResume [ ElmResume ])
        , TechItemData
            "Rust"
            Nothing
            (markedString "Rust is my primary language when I want a good balance of speed and safety:")
            [ markedString "At `InventoryFlow`, I’m building multi-supplier catalog ingestion, normalization, and build-performance architecture in Rust with DuckDB"
            , markedString "At `Nobie`, I built cell-based Excel-parity spreadsheet rendering (`wgpu`), PDF printing, and core Excel add-in backend systems in Rust"
            , markedString "In `Pentagram`, I’m building the basics of a Rust bootstrap pipeline and interactive shell"
            ]
            (portfolioAndResume [ GeneralResume, GoResume ])
        , TechItemData
            "scale"
            Nothing
            (markedString "I engineer data pipelines, build infrastructure, and multi-tenant services to hold up under load:")
            [ markedString "At `InventoryFlow`, I work on catalog ingestion and normalization performance across dozens of suppliers and millions of parts"
            , markedString "At `Nobie`, I scaled `testing` infrastructure across a massive spreadsheet corpus and remote `Kubernetes` build fleets"
            , markedString "At `Meya`, I participated in designing our multi-tenant `Google Cloud Platform` architecture and tuned `Kubernetes` horizontal pod autoscaling with load tests"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "security"
            Nothing
            (markedString "Following sound security practices—isolation boundaries, least privilege, and proper use of hashes and encryption—is baseline engineering:")
            [ markedString "At `Meya`, I helped design our isolation model for running untrusted code in `Kubernetes` and set up our sensitive data system using rotating encryption keys"
            ]
            portfolioOnly
        , TechItemData
            "SQL"
            Nothing
            (markedString "I use SQL across analytical pipelines, OLTP query tuning, and internal reporting tools:")
            [ markedString "At `InventoryFlow`, I work with DuckDB SQL across a multi-supplier catalog pipeline"
            , markedString "At `Census`, I analyzed query plans to eliminate `Ruby on Rails` N+1 bottlenecks"
            , markedString "At `Sonova`, I optimized ad hoc SQL queries on large datasets and built a materialized-view data warehouse for `C#` dev/QA tools"
            ]
            portfolioOnly
        , TechItemData
            "SVG"
            Nothing
            (markedString "I use SVG in HTML applications for diagrams, icons, and illustrations:")
            [ markedString "At `Sonova`, I created an interactive SVG network topology diagram (via D3.js and JavaScript) for `teaching` our server and database layout"
            , markedString "At `Sonova`, I designed SVG icons for a hybrid HTML desktop app"
            , markedString "For `My Portfolio and Resume`, I constructed SVG illustrations in `Elm` and animated them with `CSS`"
            ]
            portfolioOnly
        , TechItemData
            "system architecture"
            Nothing
            (markedString "Good system architecture balances business and technical requirements with clear ownership boundaries and maintainability:")
            [ markedString "At `InventoryFlow`, I manage data catalog build architecture in `Rust` and DuckDB using DAG parallelism and streaming execution"
            , markedString "At `Nobie`, I led the `Buck2` build migration and `Google Cloud Platform` / `Kubernetes` remote execution architecture"
            , markedString "At `Meya`, I co-designed our v2 `event streams` platform for extensibility, `scale`, and `security`"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "testing"
            Nothing
            (markedString "In `making` software, you alternate between coding, `debugging`, and testing—so fast, reliable automated tests pay for themselves quickly:")
            [ markedString "At `Nobie`, I scaled test infrastructure across a massive spreadsheet corpus, CAS-backed visual/formula snapshot tests, and scripted system-level tests"
            , markedString "At `Meya`, I built unit testing patterns against mocked `event streams`, practised TDD on `integration` work, and staged `Kubernetes` migrations"
            , markedString "At `Sonova`, I followed TDD to build a test-run comparison tool and worked on hearing instrument test software"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "TypeScript"
            Nothing
            (markedString "I use TypeScript across full-stack web apps, frontend SDKs, and desktop add-in codebases:")
            [ markedString "At `Nobie`, I developed core Excel add-in systems in TypeScript"
            , markedString "At `Census`, I led an incremental import-DAG-based strict TypeScript rollout across a large `Vue` codebase"
            , markedString "At `Meya`, I implemented our web chat SDK in TypeScript using `React` and `WebSockets`"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "Vue"
            Nothing
            (markedString "At `Census`, I used Vue with `TypeScript` across a large Reverse ETL frontend:")
            [ markedString "I delivered full-stack features across syncs, connectors, and datasets in Vue and `Ruby on Rails`"
            , markedString "I led frontend stack modernization: Webpack to Vite, incremental import-DAG-based strict `TypeScript`, and Vue 2 to 3"
            ]
            (portfolioAndResume [ GeneralResume ])
        , TechItemData
            "WebSockets"
            Nothing
            (markedString "At `Meya`, I used WebSockets to implement `event streams` for our `React` and Flutter chat clients, providing low-latency updates across platforms.")
            []
            portfolioOnly
        , TechItemData
            "wgpu"
            Nothing
            (markedString "At `Nobie`, I built cell-based Excel-parity spreadsheet rendering in `Rust` using wgpu, covering styles, text, and PDF printing.")
            []
            portfolioOnly
        ]
    , noCapitalizeNames = [ "Node.js", "wgpu" ]
    }

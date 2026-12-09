module Data.Basic exposing
    ( BasicData
    , homepageURL
    , initBasicData
    , sourceURL
    )

import MarkedString exposing (MarkedString, markedString)


type alias BasicData =
    { name : String
    , pronouns : String
    , emailAddress : String
    , currentLocation : String
    , homepageURL : String
    , tagline : String
    , portfolioIntroPoints : List String
    , resumeIntro : MarkedString
    , quote : ( String, String )
    , sourceURL : String
    , sourceShortURL : Maybe String
    }


homepageURL : String
homepageURL =
    "https://dcecile.github.io"


sourceURL : String
sourceURL =
    "https://github.com/dcecile/dcecile-resume-portfolio"


initBasicData : BasicData
initBasicData =
    { name = "Dan Cecile"
    , pronouns = "he/him"
    , emailAddress = "dancecile@gmail.com"
    , currentLocation = "Canada (remote, Eastern Time)"
    , homepageURL = homepageURL
    , tagline = "Senior Software Engineer: Systems & Product"
    , portfolioIntroPoints =
        [ "I’ve been making high quality software for 15+ years. Full-stack web apps, data pipelines, build systems, desktop applications. No matter the programming language, whether it’s Rust or Ruby, good software engineering and effective communication are what make projects succeed."
        , "All problems in software are ambiguous, and I work closely with stakeholders until a practical solution is fully delivered. For quality, I leverage automated tests, static checks, and strict architecture review. For speed, I’m constantly monitoring and optimizing both local dev and CI processes."
        , "Let’s ship some great software."
        ]
    , resumeIntro =
        markedString "`15+ years` building software across web apps, data pipelines, build systems, and desktop apps. Focused on `engineering quality`, `dev & CI speed`, and `clear communication` to deliver practical solutions."
    , quote = ( "“To love the plateau is to love what is most essential and enduring in your life.”", "George Leonard (Mastery)" )
    , sourceURL = sourceURL
    , sourceShortURL = Just "https://git.io/dcecile-resume"
    }

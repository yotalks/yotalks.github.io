module Types exposing (..)

import Browser.Navigation as Nav
import Dict exposing (Dict)
import Set exposing (Set)
import Url exposing (Url)


type alias Flags =
    { theme : String
    , articlesView : String
    , width : Int
    , height : Int
    , buildVersion : String
    }


type alias Viewport =
    { width : Int
    , height : Int
    }


type Theme
    = Dark
    | Light


type RemoteData a
    = Loading
    | Failure String
    | Success a


type alias Socials =
    { youtube : String
    , x : String
    , instagram : String
    , tiktok : String
    , discord : String
    }


type alias SiteConfig =
    { siteName : String
    , metaDescription : String
    , heroTitle : String
    , heroSubtitle : String
    , heroPrimaryCta : String
    , heroSecondaryCta : String
    , argumentsTitle : String
    , argumentsSubtitle : String
    , articlesTitle : String
    , articlesSubtitle : String
    , footerText : String
    , socials : Socials
    }


type alias Definition =
    { symbol : String
    , meaning : String
    }


type alias PremiseLink =
    { title : String
    , href : String
    }


type alias Premise =
    { label : String
    , text : String
    , formal : String
    , links : List PremiseLink
    }


type alias Conclusion =
    { label : String
    , text : String
    , formal : String
    }


type alias GraphLink =
    { title : String
    , linkType : String
    , href : String
    }


type alias Argument =
    { id : String
    , title : String
    , area : String
    , summary : String
    , confidence : Int
    , definitions : List Definition
    , premises : List Premise
    , conclusion : Conclusion
    , buildsOn : List String
    , entails : List String
    , bodyHtml : String
    , outgoing : List GraphLink
    , incoming : List GraphLink
    }


type alias ArticleMeta =
    { id : String
    , title : String
    , area : String
    , subtopic : String
    , section : String
    , bottomLine : String
    , tags : List String
    , mins : Int
    , outgoing : List GraphLink
    , incoming : List GraphLink
    }


type alias Heading =
    { depth : Int
    , slug : String
    , text : String
    }


type alias ArticleBody =
    { id : String
    , bodyHtml : String
    , headings : List Heading
    }


type alias SiteData =
    { site : SiteConfig
    , arguments : List Argument
    , articles : List ArticleMeta
    }


type Route
    = Home
    | Arguments (Maybe String)
    | ArgumentDetail String
    | Articles (Maybe String) (Maybe String)
    | ArticleDetail String
    | NotFound


type ArgSort
    = SortByArea
    | SortByConfidence
    | SortByAlpha
    | SortByPremises


type ArticleSort
    = ArticleAZ
    | ArticleZA
    | ArticleShort
    | ArticleLong


type ArticleViewMode
    = ListView
    | CardView


type alias SearchItem =
    { itemType : String
    , title : String
    , href : String
    , area : String
    , description : String
    }


type alias Model =
    { key : Nav.Key
    , url : Url
    , route : Route
    , theme : Theme
    , viewport : Viewport
    , buildVersion : String
    , data : RemoteData SiteData
    , articleBodies : Dict String (RemoteData ArticleBody)

    -- Arguments index state
    , argQuery : String
    , argSort : ArgSort
    , showFrameworkTree : Bool
    , collapsedArgAreas : Set String

    -- Articles library & detail state
    , articleQuery : String
    , articleSort : ArticleSort
    , articleView : ArticleViewMode
    , collapsedAreas : Set String
    , collapsedArticleSubs : Set String
    , tocOpen : Bool

    -- Global search modal state
    , searchOpen : Bool
    , searchQuery : String
    , searchSelected : Int
    }

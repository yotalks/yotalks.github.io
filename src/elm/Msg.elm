module Msg exposing (Msg(..))

import Browser
import Http
import Types exposing (..)
import Url exposing (Url)


type Msg
    = LinkClicked Browser.UrlRequest
    | UrlChanged Url
    | WindowResized Int Int
    | GotSiteData (Result Http.Error SiteData)
    | GotArticleBody String (Result Http.Error ArticleBody)
    | ToggleTheme
    | OpenSearch
    | CloseSearch
    | SetSearchQuery String
    | SearchKeyDown String
    | GlobalKeyDown Bool String
    | SetArgQuery String
    | SetArgSort ArgSort
    | SelectArgArea (Maybe String)
    | ToggleFrameworkTree
    | ToggleArgAreaGroup String
    | ToggleAllArgAreas (List String)
    | SetArticleQuery String
    | SetArticleSort ArticleSort
    | SetArticleView ArticleViewMode
    | SelectArticleFilter (Maybe String) (Maybe String)
    | ToggleSidebarArea String
    | ToggleArticleSubGroup String
    | ToggleAllArticleSubs (List String)
    | ToggleToc
    | MobileJumpChanged String
    | NavigateTo String
    | ScrollToSection String
    | NoOp

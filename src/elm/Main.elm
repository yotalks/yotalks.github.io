port module Main exposing (main)

import Browser
import Browser.Events
import Browser.Navigation as Nav
import Decoders exposing (articleBodyDecoder, siteDataDecoder)
import Dict
import Element exposing (Element, alignBottom, alignTop, column, el, fill, height, inFront, none, paddingEach, paddingXY, px, width)
import Element.Background as Background
import Element.Font as Font
import Html.Attributes as Attr
import Http
import Json.Decode as D
import Msg exposing (Msg(..))
import Route
import Set
import Theme
import Types exposing (..)
import Url exposing (Url)
import Views.Arguments
import Views.Articles
import Views.Components exposing (footerView, headerView, searchModalView, searchResultsFor)
import Views.Home


port setTheme : String -> Cmd msg


port saveArticlesView : String -> Cmd msg


port scrollToId : String -> Cmd msg


port focusElement : String -> Cmd msg


port navigateInternal : (String -> msg) -> Sub msg


main : Program Flags Model Msg
main =
    Browser.application
        { init = init
        , view = view
        , update = update
        , subscriptions = subscriptions
        , onUrlChange = UrlChanged
        , onUrlRequest = LinkClicked
        }


init : Flags -> Url -> Nav.Key -> ( Model, Cmd Msg )
init flags url key =
    let
        route =
            Route.parseUrl url

        theme =
            if flags.theme == "light" then
                Light

            else
                Dark

        articleView =
            if flags.articlesView == "cards" then
                CardView

            else
                ListView

        initialModel =
            { key = key
            , url = url
            , route = route
            , theme = theme
            , viewport = { width = flags.width, height = flags.height }
            , buildVersion = flags.buildVersion
            , data = Loading
            , articleBodies = Dict.empty
            , argQuery = ""
            , argSort = SortByArea
            , showFrameworkTree = True
            , collapsedArgAreas = Set.empty
            , articleQuery = ""
            , articleSort = ArticleAZ
            , articleView = articleView
            , collapsedAreas = Set.empty
            , collapsedArticleSubs = Set.empty
            , tocOpen = False
            , searchOpen = False
            , searchQuery = ""
            , searchSelected = 0
            }

        ( modelWithBody, bodyCmd ) =
            ensureArticleBody route initialModel
    in
    ( modelWithBody
    , Cmd.batch
        [ fetchSiteData flags.buildVersion
        , bodyCmd
        ]
    )


versionQuery : String -> String
versionQuery v =
    if String.isEmpty v then
        ""

    else
        "?v=" ++ v


fetchSiteData : String -> Cmd Msg
fetchSiteData v =
    Http.get
        { url = "/data/site-data.json" ++ versionQuery v
        , expect = Http.expectJson GotSiteData siteDataDecoder
        }


fetchArticleBody : String -> String -> Cmd Msg
fetchArticleBody v slug =
    Http.get
        { url = "/data/articles/" ++ slug ++ ".json" ++ versionQuery v
        , expect = Http.expectJson (GotArticleBody slug) articleBodyDecoder
        }


ensureArticleBody : Route -> Model -> ( Model, Cmd Msg )
ensureArticleBody route model =
    case route of
        ArticleDetail slug ->
            case Dict.get slug model.articleBodies of
                Just (Success _) ->
                    ( model, Cmd.none )

                Just Loading ->
                    ( model, Cmd.none )

                _ ->
                    ( { model | articleBodies = Dict.insert slug Loading model.articleBodies }
                    , fetchArticleBody model.buildVersion slug
                    )

        _ ->
            ( model, Cmd.none )


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        LinkClicked urlRequest ->
            case urlRequest of
                Browser.Internal url ->
                    ( { model | searchOpen = False, searchQuery = "", searchSelected = 0 }
                    , Nav.pushUrl model.key (Url.toString url)
                    )

                Browser.External href ->
                    ( model, Nav.load href )

        UrlChanged url ->
            let
                nextRoute =
                    Route.parseUrl url

                ( updatedModel, bodyCmd ) =
                    ensureArticleBody nextRoute
                        { model
                            | url = url
                            , route = nextRoute
                            , searchOpen = False
                            , tocOpen = False
                        }

                scrollCmd =
                    case url.fragment of
                        Just frag ->
                            scrollToId frag

                        Nothing ->
                            scrollToId ""
            in
            ( updatedModel, Cmd.batch [ bodyCmd, scrollCmd ] )

        WindowResized w h ->
            ( { model | viewport = { width = w, height = h } }, Cmd.none )

        GotSiteData result ->
            case result of
                Ok siteData ->
                    let
                        scrollCmd =
                            case model.url.fragment of
                                Just frag ->
                                    scrollToId frag

                                Nothing ->
                                    Cmd.none
                    in
                    ( { model | data = Success siteData }, scrollCmd )

                Err _ ->
                    ( { model | data = Failure "Failed to load site data." }, Cmd.none )

        GotArticleBody slug result ->
            case result of
                Ok body ->
                    let
                        scrollCmd =
                            case model.url.fragment of
                                Just frag ->
                                    scrollToId frag

                                Nothing ->
                                    Cmd.none
                    in
                    ( { model | articleBodies = Dict.insert slug (Success body) model.articleBodies }
                    , scrollCmd
                    )

                Err _ ->
                    ( { model | articleBodies = Dict.insert slug (Failure "Network error") model.articleBodies }
                    , Cmd.none
                    )

        ToggleTheme ->
            let
                nextTheme =
                    case model.theme of
                        Dark ->
                            Light

                        Light ->
                            Dark

                themeStr =
                    case nextTheme of
                        Light ->
                            "light"

                        Dark ->
                            "dark"
            in
            ( { model | theme = nextTheme }, setTheme themeStr )

        OpenSearch ->
            ( { model | searchOpen = True, searchSelected = 0 }
            , focusElement "global-search-input"
            )

        CloseSearch ->
            ( { model | searchOpen = False, searchQuery = "", searchSelected = 0 }
            , Cmd.none
            )

        SetSearchQuery q ->
            ( { model | searchQuery = q, searchSelected = 0 }, Cmd.none )

        SearchKeyDown key ->
            case model.data of
                Success siteData ->
                    let
                        results =
                            searchResultsFor siteData model.searchQuery

                        count =
                            List.length results
                    in
                    if key == "Escape" then
                        ( { model | searchOpen = False, searchQuery = "", searchSelected = 0 }, Cmd.none )

                    else if key == "ArrowDown" && count > 0 then
                        ( { model | searchSelected = modBy count (model.searchSelected + 1) }, Cmd.none )

                    else if key == "ArrowUp" && count > 0 then
                        ( { model | searchSelected = modBy count (model.searchSelected - 1 + count) }, Cmd.none )

                    else if key == "Enter" then
                        case results |> List.drop model.searchSelected |> List.head of
                            Just item ->
                                ( { model | searchOpen = False, searchQuery = "", searchSelected = 0 }
                                , Nav.pushUrl model.key item.href
                                )

                            Nothing ->
                                ( model, Cmd.none )

                    else
                        ( model, Cmd.none )

                _ ->
                    ( model, Cmd.none )

        GlobalKeyDown isEditable key ->
            if key == "Escape" && model.searchOpen then
                ( { model | searchOpen = False, searchQuery = "", searchSelected = 0 }, Cmd.none )

            else if key == "/" && not isEditable && not model.searchOpen then
                ( { model | searchOpen = True, searchSelected = 0 }
                , focusElement "global-search-input"
                )

            else
                ( model, Cmd.none )

        SetArgQuery q ->
            ( { model | argQuery = q }, Cmd.none )

        SetArgSort s ->
            ( { model | argSort = s }, Cmd.none )

        SelectArgArea maybeArea ->
            ( model, Nav.replaceUrl model.key (Route.argumentsUrl maybeArea) )

        ToggleFrameworkTree ->
            ( { model | showFrameworkTree = not model.showFrameworkTree }, Cmd.none )

        ToggleArgAreaGroup area ->
            let
                nextCollapsed =
                    if Set.member area model.collapsedArgAreas then
                        Set.remove area model.collapsedArgAreas

                    else
                        Set.insert area model.collapsedArgAreas
            in
            ( { model | collapsedArgAreas = nextCollapsed }, Cmd.none )

        ToggleAllArgAreas areas ->
            let
                allCollapsed =
                    List.all (\a -> Set.member a model.collapsedArgAreas) areas

                nextCollapsed =
                    if allCollapsed then
                        Set.empty

                    else
                        Set.fromList areas
            in
            ( { model | collapsedArgAreas = nextCollapsed }, Cmd.none )

        SetArticleQuery q ->
            ( { model | articleQuery = q }, Cmd.none )

        SetArticleSort s ->
            ( { model | articleSort = s }, Cmd.none )

        SetArticleView mode ->
            let
                modeStr =
                    case mode of
                        CardView ->
                            "cards"

                        ListView ->
                            "list"
            in
            ( { model | articleView = mode }, saveArticlesView modeStr )

        SelectArticleFilter maybeArea maybeSub ->
            ( { model | articleQuery = "" }
            , Nav.pushUrl model.key (Route.articlesUrl maybeArea maybeSub)
            )

        ToggleSidebarArea area ->
            let
                nextCollapsed =
                    if Set.member area model.collapsedAreas then
                        Set.remove area model.collapsedAreas

                    else
                        Set.insert area model.collapsedAreas
            in
            ( { model | collapsedAreas = nextCollapsed }, Cmd.none )

        ToggleArticleSubGroup key ->
            let
                nextCollapsed =
                    if Set.member key model.collapsedArticleSubs then
                        Set.remove key model.collapsedArticleSubs

                    else
                        Set.insert key model.collapsedArticleSubs
            in
            ( { model | collapsedArticleSubs = nextCollapsed }, Cmd.none )

        ToggleAllArticleSubs keys ->
            let
                allCollapsed =
                    List.all (\k -> Set.member k model.collapsedArticleSubs) keys

                nextCollapsed =
                    if allCollapsed then
                        List.foldl Set.remove model.collapsedArticleSubs keys

                    else
                        List.foldl Set.insert model.collapsedArticleSubs keys
            in
            ( { model | collapsedArticleSubs = nextCollapsed }, Cmd.none )

        ToggleToc ->
            ( { model | tocOpen = not model.tocOpen }, Cmd.none )

        MobileJumpChanged val ->
            if val == "overview" then
                ( { model | articleQuery = "" }, Nav.pushUrl model.key "/articles" )

            else if String.startsWith "area::" val then
                let
                    area =
                        String.dropLeft 6 val
                in
                ( { model | articleQuery = "" }, Nav.pushUrl model.key (Route.articlesUrl (Just area) Nothing) )

            else if String.startsWith "sub::" val then
                case String.split "::" (String.dropLeft 5 val) of
                    [ area, sub ] ->
                        ( { model | articleQuery = "" }, Nav.pushUrl model.key (Route.articlesUrl (Just area) (Just sub)) )

                    _ ->
                        ( model, Cmd.none )

            else
                ( model, Cmd.none )

        NavigateTo href ->
            ( { model | searchOpen = False }, Nav.pushUrl model.key href )

        ScrollToSection sectionId ->
            ( model, scrollToId sectionId )

        NoOp ->
            ( model, Cmd.none )


subscriptions : Model -> Sub Msg
subscriptions _ =
    Sub.batch
        [ Browser.Events.onKeyDown keyDownDecoder
        , Browser.Events.onResize WindowResized
        , navigateInternal NavigateTo
        ]


keyDownDecoder : D.Decoder Msg
keyDownDecoder =
    D.map3
        (\key metaOrCtrl tagName ->
            let
                isEditable =
                    tagName == "INPUT" || tagName == "TEXTAREA" || tagName == "SELECT"
            in
            if metaOrCtrl && (key == "k" || key == "K") then
                OpenSearch

            else
                GlobalKeyDown isEditable key
        )
        (D.field "key" D.string)
        (D.map2 (\c m -> c || m) (D.field "ctrlKey" D.bool) (D.field "metaKey" D.bool))
        (D.oneOf [ D.at [ "target", "tagName" ] D.string, D.succeed "" ])


pageTitle : Model -> String
pageTitle model =
    case model.data of
        Success data ->
            let
                name =
                    data.site.siteName
            in
            case model.route of
                Home ->
                    name ++ " — Arguments & Articles"

                Arguments _ ->
                    data.site.argumentsTitle ++ " — " ++ name

                ArgumentDetail slug ->
                    data.arguments
                        |> List.filter (\a -> a.id == slug)
                        |> List.head
                        |> Maybe.map (\a -> a.title ++ " — " ++ name)
                        |> Maybe.withDefault ("Not Found — " ++ name)

                Articles _ _ ->
                    data.site.articlesTitle ++ " — " ++ name

                ArticleDetail slug ->
                    data.articles
                        |> List.filter (\a -> a.id == slug)
                        |> List.head
                        |> Maybe.map (\a -> a.title ++ " — " ++ name)
                        |> Maybe.withDefault ("Not Found — " ++ name)

                NotFound ->
                    "Not Found — " ++ name

        _ ->
            "YO Teaches"


view : Model -> Browser.Document Msg
view model =
    let
        p =
            Theme.palette model.theme

        isMobile =
            model.viewport.width < 680

        baseAttrs =
            [ Background.color p.bg
            , Font.color p.text
            , Theme.fontSans
            , Font.size 16
            , width fill
            ]

        ( overlays, pageContent ) =
            case model.data of
                Loading ->
                    ( []
                    , el [ width fill, paddingXY 20 80 ] (Theme.skeletonBlock p 360)
                    )

                Failure err ->
                    ( []
                    , Theme.notFoundView p
                        { title = "Could not load site"
                        , body = err
                        , backUrl = "/"
                        , backLabel = "← Reload"
                        }
                    )

                Success data ->
                    let
                        headerOverlay =
                            inFront (headerView p model.theme isMobile data.site model.route)

                        modalOverlay =
                            if model.searchOpen then
                                [ inFront (searchModalView p isMobile model data) ]

                            else
                                []

                        mainBody =
                            case model.route of
                                Home ->
                                    Views.Home.view p isMobile data

                                Arguments maybeArea ->
                                    Views.Arguments.indexView p isMobile model data maybeArea

                                ArgumentDetail slug ->
                                    Views.Arguments.detailView p isMobile data slug

                                Articles maybeArea maybeSub ->
                                    Views.Articles.indexView p model data maybeArea maybeSub

                                ArticleDetail slug ->
                                    Views.Articles.detailView p isMobile model data slug

                                NotFound ->
                                    Theme.notFoundView p
                                        { title = "404 — Page not found"
                                        , body = "That page does not exist."
                                        , backUrl = "/"
                                        , backLabel = "← Back home"
                                        }
                    in
                    ( headerOverlay :: modalOverlay
                    , column
                        [ width fill
                        , Element.htmlAttribute (Attr.style "min-height" "100vh")
                        , paddingEach { top = Theme.headerHeight, right = 0, bottom = 0, left = 0 }
                        ]
                        [ el
                            [ width fill
                            , alignTop
                            , Element.htmlAttribute (Attr.style "flex-grow" "1")
                            ]
                            mainBody
                        , el [ width fill, alignBottom ]
                            (footerView p isMobile data.site)
                        ]
                    )
    in
    { title = pageTitle model
    , body =
        [ Element.layoutWith
            { options =
                [ Element.focusStyle
                    { borderColor = Just p.accentBorder
                    , backgroundColor = Nothing
                    , shadow = Nothing
                    }
                ]
            }
            (baseAttrs ++ overlays)
            pageContent
        ]
    }

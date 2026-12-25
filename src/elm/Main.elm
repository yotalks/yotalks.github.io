port module Main exposing (main)

import Browser
import Browser.Events
import Browser.Navigation as Nav
import Decoders exposing (articleBodyDecoder, siteDataDecoder)
import Dict
import Html exposing (..)
import Html.Attributes as Attr
import Http
import Json.Decode as D
import Msg exposing (Msg(..))
import Route
import Set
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
            , data = Loading
            , articleBodies = Dict.empty
            , argQuery = ""
            , argSort = SortByArea
            , showFrameworkTree = True
            , articleQuery = ""
            , articleSort = ArticleAZ
            , articleView = articleView
            , collapsedAreas = Set.empty
            , searchOpen = False
            , searchQuery = ""
            , searchSelected = 0
            }

        ( modelWithBody, bodyCmd ) =
            ensureArticleBody route initialModel
    in
    ( modelWithBody
    , Cmd.batch
        [ fetchSiteData
        , bodyCmd
        ]
    )


fetchSiteData : Cmd Msg
fetchSiteData =
    Http.get
        { url = "/data/site-data.json"
        , expect = Http.expectJson GotSiteData siteDataDecoder
        }


fetchArticleBody : String -> Cmd Msg
fetchArticleBody slug =
    Http.get
        { url = "/data/articles/" ++ slug ++ ".json"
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
                    , fetchArticleBody slug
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
                        }

                scrollCmd =
                    case url.fragment of
                        Just frag ->
                            scrollToId frag

                        Nothing ->
                            scrollToId ""
            in
            ( updatedModel, Cmd.batch [ bodyCmd, scrollCmd ] )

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
    { title = pageTitle model
    , body =
        [ case model.data of
            Loading ->
                div [ Attr.class "app-root" ]
                    [ main_ [ Attr.class "main-content" ]
                        [ div [ Attr.class "skeleton-block", Attr.attribute "aria-busy" "true", Attr.attribute "aria-label" "Loading" ] [] ]
                    ]

            Failure err ->
                div [ Attr.class "app-root" ]
                    [ main_ [ Attr.class "main-content" ]
                        [ div [ Attr.class "not-found-shell" ]
                            [ h1 [] [ text "Could not load site" ]
                            , p [] [ text err ]
                            ]
                        ]
                    ]

            Success data ->
                div [ Attr.class "app-root" ]
                    [ headerView data.site model.route
                    , main_ [ Attr.class "main-content" ]
                        [ case model.route of
                            Home ->
                                Views.Home.view data

                            Arguments maybeArea ->
                                Views.Arguments.indexView model data maybeArea

                            ArgumentDetail slug ->
                                Views.Arguments.detailView data slug

                            Articles maybeArea maybeSub ->
                                Views.Articles.indexView model data maybeArea maybeSub

                            ArticleDetail slug ->
                                Views.Articles.detailView model data slug

                            NotFound ->
                                div [ Attr.class "not-found-shell" ]
                                    [ h1 [] [ text "404 — Page not found" ]
                                    , p [] [ text "That page does not exist." ]
                                    , a [ Attr.href "/", Attr.class "btn-primary" ] [ text "← Back home" ]
                                    ]
                        ]
                    , footerView data.site
                    , searchModalView model data
                    ]
        ]
    }

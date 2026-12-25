module Views.Components exposing
    ( confidenceDots
    , connectionsSection
    , footerView
    , headerView
    , searchIcon
    , searchModalView
    , searchResultsFor
    )

import Helpers exposing (confidenceLabel)
import Html exposing (..)
import Html.Attributes as Attr
import Html.Events as Events
import Json.Decode as D
import Msg exposing (Msg(..))
import Svg
import Svg.Attributes as SAttr
import Types exposing (..)


headerView : SiteConfig -> Route -> Html Msg
headerView site route =
    let
        argsActive =
            case route of
                Arguments _ ->
                    True

                ArgumentDetail _ ->
                    True

                _ ->
                    False

        artsActive =
            case route of
                Articles _ _ ->
                    True

                ArticleDetail _ ->
                    True

                _ ->
                    False
    in
    header [ Attr.class "site-header" ]
        [ div [ Attr.class "header-inner" ]
            [ a [ Attr.href "/", Attr.class "brand", Attr.attribute "aria-label" (site.siteName ++ " Home") ]
                [ img
                    [ Attr.src "/logo.jpg"
                    , Attr.alt (site.siteName ++ " logo")
                    , Attr.class "brand-logo"
                    , Attr.width 28
                    , Attr.height 28
                    ]
                    []
                , span [] [ text site.siteName ]
                ]
            , nav [ Attr.class "nav-links", Attr.attribute "aria-label" "Main navigation" ]
                [ a
                    [ Attr.href "/arguments"
                    , Attr.class
                        (if argsActive then
                            "nav-link active"

                         else
                            "nav-link"
                        )
                    ]
                    [ text "Arguments" ]
                , a
                    [ Attr.href "/articles"
                    , Attr.class
                        (if artsActive then
                            "nav-link active"

                         else
                            "nav-link"
                        )
                    ]
                    [ text "Articles" ]
                ]
            , div [ Attr.class "header-actions" ]
                [ button
                    [ Attr.type_ "button"
                    , Attr.class "search-trigger"
                    , Attr.attribute "aria-label" "Search arguments and articles"
                    , Events.onClick OpenSearch
                    ]
                    [ searchIcon 14
                    , span [ Attr.class "search-label" ] [ text "Search" ]
                    , span [ Attr.class "kbd" ] [ text "/" ]
                    ]
                , button
                    [ Attr.type_ "button"
                    , Attr.class "icon-btn"
                    , Attr.attribute "aria-label" "Toggle color theme"
                    , Attr.title "Toggle theme"
                    , Events.onClick ToggleTheme
                    ]
                    [ sunIcon ]
                ]
            ]
        ]


footerView : SiteConfig -> Html Msg
footerView site =
    let
        socials =
            site.socials
    in
    footer [ Attr.class "site-footer" ]
        [ div [ Attr.class "footer-inner" ]
            [ span [ Attr.class "footer-brand" ] [ text site.footerText ]
            , div [ Attr.class "social-links", Attr.attribute "aria-label" "Social media" ]
                (List.filterMap identity
                    [ socialLink socials.youtube "YouTube" youtubeIcon
                    , socialLink socials.x "X" xIcon
                    , socialLink socials.instagram "Instagram" instagramIcon
                    , socialLink socials.tiktok "TikTok" tiktokIcon
                    , socialLink socials.discord "Discord" discordIcon
                    ]
                )
            , span [ Attr.class "footer-hint" ]
                [ text "Press "
                , span [ Attr.class "kbd" ] [ text "/" ]
                , text " to search"
                ]
            ]
        ]


socialLink : String -> String -> Html Msg -> Maybe (Html Msg)
socialLink href label icon =
    if String.isEmpty (String.trim href) then
        Nothing

    else
        Just
            (a
                [ Attr.href href
                , Attr.target "_blank"
                , Attr.rel "noopener noreferrer"
                , Attr.class "social-link"
                , Attr.attribute "aria-label" label
                , Attr.title label
                ]
                [ icon ]
            )


confidenceDots : Bool -> Int -> Html msg
confidenceDots isSmall score =
    let
        dotClass i =
            let
                base =
                    if isSmall then
                        "confidence-dot sm"

                    else
                        "confidence-dot"
            in
            if i < score then
                base ++ " filled"

            else
                base
    in
    span
        [ Attr.class "confidence-dots"
        , Attr.title ("Confidence: " ++ String.fromInt score ++ "/10 (" ++ confidenceLabel score ++ ")")
        , Attr.attribute "aria-label" (String.fromInt score ++ " out of 10 (" ++ confidenceLabel score ++ ")")
        ]
        (List.range 0 9
            |> List.map (\i -> span [ Attr.class (dotClass i) ] [])
        )


connectionsSection : List GraphLink -> List GraphLink -> Html Msg
connectionsSection outgoing incoming =
    if List.isEmpty outgoing && List.isEmpty incoming then
        text ""

    else
        let
            gridClass =
                if not (List.isEmpty outgoing) && not (List.isEmpty incoming) then
                    "connections-grid"

                else
                    "connections-grid single-col"
        in
        section [ Attr.class gridClass, Attr.attribute "aria-label" "Related notes" ]
            [ if List.isEmpty outgoing then
                text ""

              else
                connPanel "Related" outgoing
            , if List.isEmpty incoming then
                text ""

              else
                connPanel "Referenced by" incoming
            ]


connPanel : String -> List GraphLink -> Html Msg
connPanel heading links =
    div [ Attr.class "conn-panel" ]
        [ h3 [ Attr.class "conn-title" ] [ text heading ]
        , ul [ Attr.class "conn-list" ]
            (List.map
                (\n ->
                    li [ Attr.class "conn-item" ]
                        [ a [ Attr.href n.href ]
                            [ span [ Attr.class "conn-item-title" ] [ text n.title ]
                            , span
                                [ Attr.class
                                    (if n.linkType == "argument" then
                                        "conn-item-type arg"

                                     else
                                        "conn-item-type"
                                    )
                                ]
                                [ text
                                    (if n.linkType == "argument" then
                                        "ARG"

                                     else
                                        "ARTICLE"
                                    )
                                ]
                            ]
                        ]
                )
                links
            )
        ]


searchResultsFor : SiteData -> String -> List SearchItem
searchResultsFor data rawQuery =
    let
        q =
            String.trim (String.toLower rawQuery)
    in
    if String.isEmpty q then
        []

    else
        let
            argItems =
                List.map
                    (\a ->
                        { itemType = "argument"
                        , title = a.title
                        , href = "/arguments/" ++ a.id
                        , area = a.area
                        , description = a.summary
                        }
                    )
                    data.arguments

            artItems =
                List.map
                    (\t ->
                        { itemType = "article"
                        , title = t.title
                        , href = "/articles/" ++ t.id
                        , area = t.area
                        , description = t.bottomLine
                        }
                    )
                    data.articles

            score item =
                let
                    tLower =
                        String.toLower item.title

                    aLower =
                        String.toLower item.area

                    dLower =
                        String.toLower item.description
                in
                if String.startsWith q tLower then
                    100

                else if String.contains q tLower then
                    75

                else if String.contains q aLower then
                    45

                else if String.contains q dLower then
                    25

                else
                    0
        in
        (argItems ++ artItems)
            |> List.filterMap
                (\item ->
                    let
                        s =
                            score item
                    in
                    if s > 0 then
                        Just ( s, item )

                    else
                        Nothing
                )
            |> List.sortBy (\( s, item ) -> ( -s, item.title ))
            |> List.take 12
            |> List.map Tuple.second


searchModalView : Model -> SiteData -> Html Msg
searchModalView model data =
    if not model.searchOpen then
        text ""

    else
        let
            results =
                searchResultsFor data model.searchQuery
        in
        div
            [ Attr.class "search-backdrop"
            , Attr.attribute "role" "dialog"
            , Attr.attribute "aria-modal" "true"
            , Attr.attribute "aria-label" "Search"
            , Events.onClick CloseSearch
            ]
            [ div
                [ Attr.class "search-dialog"
                , Events.stopPropagationOn "click" (D.succeed ( NoOp, True ))
                ]
                [ div [ Attr.class "search-input-wrap" ]
                    [ searchIcon 16
                    , input
                        [ Attr.type_ "text"
                        , Attr.id "global-search-input"
                        , Attr.placeholder "Search arguments, articles, premises..."
                        , Attr.autocomplete False
                        , Attr.value model.searchQuery
                        , Events.onInput SetSearchQuery
                        , Events.on "keydown" (D.map SearchKeyDown (D.field "key" D.string))
                        ]
                        []
                    , span [ Attr.class "kbd" ] [ text "ESC" ]
                    ]
                , div [ Attr.class "search-results" ]
                    (if String.isEmpty (String.trim model.searchQuery) then
                        [ div [ Attr.class "search-empty" ] [ text "Type to search arguments and articles…" ] ]

                     else if List.isEmpty results then
                        [ div [ Attr.class "search-empty" ] [ text "No matches found." ] ]

                     else
                        List.indexedMap
                            (\idx item ->
                                a
                                    [ Attr.href item.href
                                    , Attr.class
                                        (if idx == model.searchSelected then
                                            "search-result selected"

                                         else
                                            "search-result"
                                        )
                                    ]
                                    [ div [ Attr.class "search-result-top" ]
                                        [ span [ Attr.class "search-result-title" ] [ text item.title ]
                                        , span
                                            [ Attr.class
                                                (if item.itemType == "argument" then
                                                    "conn-item-type arg"

                                                 else
                                                    "conn-item-type"
                                                )
                                            ]
                                            [ text
                                                (if item.itemType == "argument" then
                                                    "ARG · " ++ item.area

                                                 else
                                                    "ARTICLE · " ++ item.area
                                                )
                                            ]
                                        ]
                                    , div [ Attr.class "search-result-desc" ] [ text item.description ]
                                    ]
                            )
                            results
                    )
                ]
            ]


searchIcon : Int -> Html msg
searchIcon sz =
    let
        s =
            String.fromInt sz
    in
    Svg.svg
        [ SAttr.width s
        , SAttr.height s
        , SAttr.viewBox "0 0 24 24"
        , SAttr.fill "none"
        , SAttr.stroke "currentColor"
        , SAttr.strokeWidth "2"
        ]
        [ Svg.circle [ SAttr.cx "11", SAttr.cy "11", SAttr.r "8" ] []
        , Svg.path [ SAttr.d "m21 21-4.3-4.3" ] []
        ]


sunIcon : Html msg
sunIcon =
    Svg.svg
        [ SAttr.width "15"
        , SAttr.height "15"
        , SAttr.viewBox "0 0 24 24"
        , SAttr.fill "none"
        , SAttr.stroke "currentColor"
        , SAttr.strokeWidth "2"
        ]
        [ Svg.circle [ SAttr.cx "12", SAttr.cy "12", SAttr.r "4" ] []
        , Svg.path [ SAttr.d "M12 2v2M12 20v2M4.93 4.93l1.41 1.41M17.66 17.66l1.41 1.41M2 12h2M20 12h2M6.34 17.66l-1.41 1.41M19.07 4.93l-1.41 1.41" ] []
        ]


youtubeIcon : Html msg
youtubeIcon =
    Svg.svg [ SAttr.width "17", SAttr.height "17", SAttr.viewBox "0 0 24 24", SAttr.fill "currentColor" ]
        [ Svg.path [ SAttr.d "M23.5 6.2a3.01 3.01 0 0 0-2.12-2.13C19.5 3.55 12 3.55 12 3.55s-7.5 0-9.38.52A3.01 3.01 0 0 0 .5 6.2 31.4 31.4 0 0 0 0 12a31.4 31.4 0 0 0 .5 5.8 3.01 3.01 0 0 0 2.12 2.13c1.88.52 9.38.52 9.38.52s7.5 0 9.38-.52a3.01 3.01 0 0 0 2.12-2.13A31.4 31.4 0 0 0 24 12a31.4 31.4 0 0 0-.5-5.8ZM9.6 15.6V8.4l6.27 3.6-6.27 3.6Z" ] [] ]


xIcon : Html msg
xIcon =
    Svg.svg [ SAttr.width "15", SAttr.height "15", SAttr.viewBox "0 0 24 24", SAttr.fill "currentColor" ]
        [ Svg.path [ SAttr.d "M18.244 2.25h3.308l-7.227 8.26 8.502 11.24H16.17l-5.214-6.817L4.99 21.75H1.68l7.73-8.835L1.254 2.25H8.08l4.713 6.231zm-1.161 17.52h1.833L7.084 4.126H5.117z" ] [] ]


instagramIcon : Html msg
instagramIcon =
    Svg.svg
        [ SAttr.width "16"
        , SAttr.height "16"
        , SAttr.viewBox "0 0 24 24"
        , SAttr.fill "none"
        , SAttr.stroke "currentColor"
        , SAttr.strokeWidth "2"
        , SAttr.strokeLinecap "round"
        , SAttr.strokeLinejoin "round"
        ]
        [ Svg.rect [ SAttr.width "20", SAttr.height "20", SAttr.x "2", SAttr.y "2", SAttr.rx "5", SAttr.ry "5" ] []
        , Svg.path [ SAttr.d "M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z" ] []
        , Svg.line [ SAttr.x1 "17.5", SAttr.x2 "17.51", SAttr.y1 "6.5", SAttr.y2 "6.5" ] []
        ]


tiktokIcon : Html msg
tiktokIcon =
    Svg.svg [ SAttr.width "15", SAttr.height "15", SAttr.viewBox "0 0 24 24", SAttr.fill "currentColor" ]
        [ Svg.path [ SAttr.d "M19.59 6.69a4.83 4.83 0 0 1-3.77-4.25V2h-3.45v13.67a2.89 2.89 0 0 1-5.2 1.74 2.89 2.89 0 0 1 2.31-4.64c.298 0 .593.046.875.137V9.4a6.33 6.33 0 0 0-.875-.06A6.34 6.34 0 0 0 3.13 15.7a6.34 6.34 0 0 0 10.86 4.44 6.27 6.27 0 0 0 1.84-4.46V8.7a8.16 8.16 0 0 0 4.77 1.52v-3.4c-.34 0-.68-.04-1.01-.13Z" ] [] ]


discordIcon : Html msg
discordIcon =
    Svg.svg [ SAttr.width "17", SAttr.height "17", SAttr.viewBox "0 0 24 24", SAttr.fill "currentColor" ]
        [ Svg.path [ SAttr.d "M20.32 4.37a19.8 19.8 0 0 0-4.89-1.52.07.07 0 0 0-.08.04c-.21.38-.45.87-.61 1.25a18.27 18.27 0 0 0-5.48 0 12.64 12.64 0 0 0-.62-1.25.08.08 0 0 0-.08-.04 19.74 19.74 0 0 0-4.88 1.52.07.07 0 0 0-.03.03C.53 9.05-.32 13.58.1 18.06a.08.08 0 0 0 .03.05 19.9 19.9 0 0 0 5.99 3.03.08.08 0 0 0 .09-.03c.46-.63.87-1.3 1.22-2a.08.08 0 0 0-.04-.11 13.1 13.1 0 0 1-1.87-.89.08.08 0 0 1-.01-.13c.13-.09.25-.19.37-.29a.07.07 0 0 1 .08-.01c3.93 1.79 8.18 1.79 12.06 0a.07.07 0 0 1 .08.01c.12.1.25.2.37.29a.08.08 0 0 1-.01.13 12.3 12.3 0 0 1-1.87.89.08.08 0 0 0-.04.11c.36.7.77 1.37 1.22 2a.08.08 0 0 0 .09.03 19.84 19.84 0 0 0 6-3.03.08.08 0 0 0 .03-.05c.5-5.18-.84-9.68-3.55-13.66a.06.06 0 0 0-.03-.03ZM8.02 15.33c-1.18 0-2.16-1.08-2.16-2.42 0-1.33.96-2.42 2.16-2.42 1.21 0 2.18 1.1 2.16 2.42 0 1.34-.96 2.42-2.16 2.42Zm7.97 0c-1.18 0-2.16-1.08-2.16-2.42 0-1.33.96-2.42 2.16-2.42 1.21 0 2.18 1.1 2.16 2.42 0 1.34-.95 2.42-2.16 2.42Z" ] [] ]

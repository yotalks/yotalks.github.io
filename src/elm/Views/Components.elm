module Views.Components exposing
    ( confidenceDots
    , connectionsSection
    , footerView
    , headerView
    , searchModalView
    , searchResultsFor
    )

import Element exposing (Element, alignRight, alignTop, centerX, centerY, column, el, fill, height, maximum, none, padding, paddingEach, paddingXY, px, row, spacing, text, width, wrappedRow)
import Element.Background as Background
import Element.Border as Border
import Element.Events as EEvents
import Element.Font as Font
import Element.Input as Input
import Element.Region as Region
import Helpers exposing (confidenceLabel)
import Html exposing (Html)
import Html.Attributes as Attr
import Html.Events as HEvents
import Json.Decode as D
import Msg exposing (Msg(..))
import Svg
import Svg.Attributes as SAttr
import Theme exposing (Palette)
import Types exposing (..)


headerView : Palette -> Theme -> Bool -> SiteConfig -> Route -> Element Msg
headerView p theme isMobile site route =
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

        navLinkItem label href isActive =
            Element.link
                [ paddingXY
                    (if isMobile then
                        8

                     else
                        11
                    )
                    6
                , Border.rounded Theme.radiusSm
                , Font.size 14
                , Font.medium
                , Font.color
                    (if isActive then
                        p.text

                     else
                        p.textMuted
                    )
                , Background.color
                    (if isActive then
                        p.bgSubtle

                     else
                        Element.rgba 0 0 0 0
                    )
                , Theme.transitionAttr
                , Element.mouseOver
                    [ Font.color p.text
                    , Background.color p.bgSubtle
                    ]
                ]
                { url = href, label = text label }
    in
    el
        [ width fill
        , height (px Theme.headerHeight)
        , alignTop
        , Background.color p.headerBg
        , Border.widthEach { top = 0, right = 0, bottom = 1, left = 0 }
        , Border.color p.border
        , Element.htmlAttribute (Attr.style "backdrop-filter" "blur(12px)")
        , Element.htmlAttribute (Attr.style "-webkit-backdrop-filter" "blur(12px)")
        , Element.htmlAttribute (Attr.style "z-index" "40")
        , Element.htmlAttribute (Attr.style "pointer-events" "auto")
        ]
        (row
            [ width (fill |> maximum Theme.maxWidth)
            , height fill
            , centerX
            , paddingXY
                (if isMobile then
                    12

                 else
                    20
                )
                0
            , spacing
                (if isMobile then
                    8

                 else
                    16
                )
            ]
            [ Element.link
                [ Element.htmlAttribute (Attr.attribute "aria-label" (site.siteName ++ " Home")) ]
                { url = "/"
                , label =
                    row [ spacing 9, centerY ]
                        [ Element.image
                            [ width (px 28)
                            , height (px 28)
                            , Border.rounded 999
                            , Border.width 1
                            , Border.color p.borderStrong
                            , Element.clip
                            ]
                            { src = "/logo.jpg"
                            , description = site.siteName ++ " logo"
                            }
                        , if isMobile then
                            none

                          else
                            el
                                [ Font.semiBold
                                , Font.size 15
                                , Font.color p.text
                                , Element.htmlAttribute (Attr.style "letter-spacing" "-0.025em")
                                ]
                                (text site.siteName)
                        ]
                }
            , row
                [ Region.navigation
                , Element.htmlAttribute (Attr.attribute "aria-label" "Main navigation")
                , spacing 4
                , centerX
                ]
                [ navLinkItem "Arguments" "/arguments" argsActive
                , navLinkItem "Articles" "/articles" artsActive
                ]
            , row [ spacing 8, alignRight ]
                [ Input.button
                    [ Background.color p.bgElevated
                    , Border.width 1
                    , Border.color p.border
                    , Border.rounded Theme.radiusSm
                    , paddingXY
                        (if isMobile then
                            8

                         else
                            10
                        )
                        6
                    , Font.size 13
                    , Font.color p.textMuted
                    , Theme.transitionAttr
                    , Element.mouseOver
                        [ Background.color p.bgHover
                        , Border.color p.borderStrong
                        , Font.color p.text
                        ]
                    , Element.htmlAttribute (Attr.attribute "aria-label" "Search arguments and articles")
                    ]
                    { onPress = Just OpenSearch
                    , label =
                        row [ spacing 7, centerY ]
                            ([ el [ centerY ] (Element.html (searchIcon 14)) ]
                                ++ (if isMobile then
                                        []

                                    else
                                        [ text "Search" ]
                                   )
                                ++ [ Theme.kbdBadge p "/" ]
                            )
                    }
                , Input.button
                    [ width (px 34)
                    , height (px 34)
                    , Background.color p.bgElevated
                    , Border.width 1
                    , Border.color p.border
                    , Border.rounded Theme.radiusSm
                    , Font.color p.textMuted
                    , Theme.transitionAttr
                    , Element.mouseOver
                        [ Background.color p.bgHover
                        , Border.color p.borderStrong
                        , Font.color p.text
                        ]
                    , Element.htmlAttribute (Attr.attribute "aria-label" "Toggle color theme")
                    , Element.htmlAttribute (Attr.title "Toggle theme")
                    ]
                    { onPress = Just ToggleTheme
                    , label =
                        el [ centerX, centerY ]
                            (Element.html
                                (case theme of
                                    Dark ->
                                        sunIcon

                                    Light ->
                                        moonIcon
                                )
                            )
                    }
                ]
            ]
        )


footerView : Palette -> Bool -> SiteConfig -> Element Msg
footerView p isMobile site =
    let
        socials =
            site.socials

        socialItems =
            List.filterMap identity
                [ socialLink p socials.youtube "YouTube" youtubeIcon
                , socialLink p socials.x "X" xIcon
                , socialLink p socials.instagram "Instagram" instagramIcon
                , socialLink p socials.tiktok "TikTok" tiktokIcon
                , socialLink p socials.discord "Discord" discordIcon
                ]

        inner =
            if isMobile then
                column
                    [ width (fill |> maximum Theme.maxWidth)
                    , centerX
                    , paddingXY 16 24
                    , spacing 14
                    ]
                    [ el [ Font.size 13, Font.color p.textDim ] (text site.footerText)
                    , wrappedRow
                        [ spacing 8
                        , Element.htmlAttribute (Attr.attribute "aria-label" "Social media")
                        ]
                        socialItems
                    ]

            else
                row
                    [ width (fill |> maximum Theme.maxWidth)
                    , centerX
                    , paddingXY 20 26
                    , spacing 16
                    ]
                    [ el [ Font.size 13, Font.color p.textDim ] (text site.footerText)
                    , row
                        [ alignRight
                        , spacing 8
                        , Element.htmlAttribute (Attr.attribute "aria-label" "Social media")
                        ]
                        socialItems
                    ]
    in
    el
        [ width fill
        , Region.footer
        , Border.widthEach { top = 1, right = 0, bottom = 0, left = 0 }
        , Border.color p.border
        , paddingEach { top = 0, right = 0, bottom = 6, left = 0 }
        ]
        inner


socialLink : Palette -> String -> String -> Html Msg -> Maybe (Element Msg)
socialLink p href label icon =
    if String.isEmpty (String.trim href) then
        Nothing

    else
        Just
            (Element.newTabLink
                [ width (px 32)
                , height (px 32)
                , Background.color p.bgElevated
                , Border.width 1
                , Border.color p.border
                , Border.rounded Theme.radiusSm
                , Font.color p.textMuted
                , Theme.transitionAttr
                , Element.mouseOver
                    [ Background.color p.bgHover
                    , Border.color p.borderStrong
                    , Font.color p.text
                    ]
                , Element.htmlAttribute (Attr.attribute "aria-label" label)
                , Element.htmlAttribute (Attr.title label)
                ]
                { url = href
                , label = el [ centerX, centerY ] (Element.html icon)
                }
            )


confidenceDots : Palette -> Bool -> Int -> Element msg
confidenceDots p isSmall score =
    let
        sz =
            if isSmall then
                5

            else
                7

        gap =
            if isSmall then
                3

            else
                4
    in
    row
        [ spacing gap
        , centerY
        , Element.htmlAttribute (Attr.title ("Confidence: " ++ String.fromInt score ++ "/10 (" ++ confidenceLabel score ++ ")"))
        , Element.htmlAttribute (Attr.attribute "aria-label" (String.fromInt score ++ " out of 10 (" ++ confidenceLabel score ++ ")"))
        ]
        (List.range 0 9
            |> List.map
                (\i ->
                    el
                        [ width (px sz)
                        , height (px sz)
                        , Border.rounded 999
                        , Background.color
                            (if i < score then
                                p.accent

                             else
                                p.borderStrong
                            )
                        ]
                        none
                )
        )


connectionsSection : Palette -> Bool -> List GraphLink -> List GraphLink -> Element Msg
connectionsSection p isMobile outgoing incoming =
    if List.isEmpty outgoing && List.isEmpty incoming then
        none

    else
        let
            panels =
                (if List.isEmpty outgoing then
                    []

                 else
                    [ connPanel p "Related" outgoing ]
                )
                    ++ (if List.isEmpty incoming then
                            []

                        else
                            [ connPanel p "Referenced by" incoming ]
                       )

            singleCol =
                isMobile || List.length panels == 1
        in
        el
            [ width fill
            , paddingEach { top = 28, right = 0, bottom = 0, left = 0 }
            , Element.htmlAttribute (Attr.attribute "aria-label" "Related notes")
            ]
            (Theme.grid2 singleCol 14 panels)


connPanel : Palette -> String -> List GraphLink -> Element Msg
connPanel p heading links =
    column
        [ width fill
        , height fill
        , Background.color p.bgElevated
        , Border.width 1
        , Border.color p.border
        , Border.rounded Theme.radius
        , padding 16
        , spacing 8
        ]
        [ el
            [ Theme.fontMono
            , Font.size 11
            , Font.semiBold
            , Font.color p.textDim
            , Element.htmlAttribute (Attr.style "text-transform" "uppercase")
            , Element.htmlAttribute (Attr.style "letter-spacing" "0.06em")
            ]
            (text heading)
        , column [ width fill, spacing 2 ]
            (List.map
                (\n ->
                    Element.link
                        [ width fill
                        , paddingXY 10 8
                        , Border.rounded Theme.radiusSm
                        , Theme.transitionAttr
                        , Element.mouseOver [ Background.color p.bgHover ]
                        ]
                        { url = n.href
                        , label =
                            row [ width fill, spacing 10 ]
                                [ Element.paragraph
                                    [ width fill
                                    , Font.size 14
                                    , Font.color p.textSecondary
                                    ]
                                    [ text n.title ]
                                , el
                                    [ Theme.fontMono
                                    , Font.size 10
                                    , Font.color
                                        (if n.linkType == "argument" then
                                            p.accent

                                         else
                                            p.textDim
                                        )
                                    , alignRight
                                    , alignTop
                                    , paddingEach { top = 2, right = 0, bottom = 0, left = 0 }
                                    ]
                                    (text
                                        (if n.linkType == "argument" then
                                            "ARG"

                                         else
                                            "ARTICLE"
                                        )
                                    )
                                ]
                        }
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


searchModalView : Palette -> Bool -> Model -> SiteData -> Element Msg
searchModalView p isMobile model data =
    let
        results =
            searchResultsFor data model.searchQuery
    in
    el
        [ width fill
        , height fill
        , Background.color p.backdrop
        , paddingEach
            { top =
                if isMobile then
                    16

                else
                    84
            , right = 16
            , bottom = 16
            , left = 16
            }
        , EEvents.onClick CloseSearch
        , Element.htmlAttribute (Attr.attribute "role" "dialog")
        , Element.htmlAttribute (Attr.attribute "aria-modal" "true")
        , Element.htmlAttribute (Attr.attribute "aria-label" "Search")
        , Element.htmlAttribute (Attr.style "z-index" "80")
        , Element.htmlAttribute (Attr.style "pointer-events" "auto")
        ]
        (column
            [ width (fill |> maximum 600)
            , centerX
            , alignTop
            , Background.color p.bgElevated
            , Border.width 1
            , Border.color p.borderStrong
            , Border.rounded Theme.radiusLg
            , Element.htmlAttribute (Attr.style "overflow" "hidden")
            , Element.htmlAttribute (HEvents.stopPropagationOn "click" (D.succeed ( NoOp, True )))
            ]
            [ row
                [ width fill
                , paddingXY 14 10
                , spacing 10
                , Border.widthEach { top = 0, right = 0, bottom = 1, left = 0 }
                , Border.color p.border
                ]
                [ Input.text
                    [ width fill
                    , Background.color (Element.rgba 0 0 0 0)
                    , Border.width 0
                    , paddingXY 2 6
                    , Font.size 15
                    , Font.color p.text
                    , Element.htmlAttribute (Attr.id "global-search-input")
                    , Element.htmlAttribute (Attr.autocomplete False)
                    , Element.htmlAttribute (HEvents.on "keydown" (D.map SearchKeyDown (D.field "key" D.string)))
                    ]
                    { onChange = SetSearchQuery
                    , text = model.searchQuery
                    , placeholder =
                        Just
                            (Input.placeholder
                                [ Font.color p.textDim ]
                                (text "Search arguments, articles, premises...")
                            )
                    , label = Input.labelHidden "Search arguments and articles"
                    }
                , Input.button
                    [ Element.htmlAttribute (Attr.attribute "aria-label" "Close search") ]
                    { onPress = Just CloseSearch
                    , label = Theme.kbdBadge p "ESC"
                    }
                ]
            , column
                [ width fill
                , padding 8
                , spacing 2
                , Element.htmlAttribute (Attr.style "max-height" "60vh")
                , Element.htmlAttribute (Attr.style "overflow-y" "auto")
                ]
                (if String.isEmpty (String.trim model.searchQuery) then
                    [ el
                        [ width fill
                        , paddingXY 12 22
                        , Font.size 13
                        , Font.color p.textDim
                        , Font.center
                        ]
                        (text "Type to search arguments and articles…")
                    ]

                 else if List.isEmpty results then
                    [ el
                        [ width fill
                        , paddingXY 12 22
                        , Font.size 13
                        , Font.color p.textDim
                        , Font.center
                        ]
                        (text "No matches found.")
                    ]

                 else
                    List.indexedMap
                        (\idx item ->
                            let
                                isSelected =
                                    idx == model.searchSelected
                            in
                            Element.link
                                [ width fill
                                , paddingXY 12 10
                                , Border.rounded Theme.radiusSm
                                , Background.color
                                    (if isSelected then
                                        p.bgHover

                                     else
                                        Element.rgba 0 0 0 0
                                    )
                                , Theme.transitionAttr
                                , Element.mouseOver [ Background.color p.bgHover ]
                                ]
                                { url = item.href
                                , label =
                                    column [ width fill, spacing 4 ]
                                        [ row [ width fill, spacing 10 ]
                                            [ el
                                                [ Font.size 14
                                                , Font.medium
                                                , Font.color p.text
                                                , width fill
                                                ]
                                                (Element.paragraph [] [ text item.title ])
                                            , el
                                                [ Theme.fontMono
                                                , Font.size 10
                                                , Font.color
                                                    (if item.itemType == "argument" then
                                                        p.accent

                                                     else
                                                        p.textDim
                                                    )
                                                , alignRight
                                                , alignTop
                                                ]
                                                (text
                                                    (if item.itemType == "argument" then
                                                        "ARG · " ++ item.area

                                                     else
                                                        "ARTICLE · " ++ item.area
                                                    )
                                                )
                                            ]
                                        , if String.isEmpty item.description then
                                            none

                                          else
                                            Element.paragraph
                                                [ Font.size 12
                                                , Font.color p.textMuted
                                                ]
                                                [ text item.description ]
                                        ]
                                }
                        )
                        results
                )
            ]
        )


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


moonIcon : Html msg
moonIcon =
    Svg.svg
        [ SAttr.width "15"
        , SAttr.height "15"
        , SAttr.viewBox "0 0 24 24"
        , SAttr.fill "none"
        , SAttr.stroke "currentColor"
        , SAttr.strokeWidth "2"
        ]
        [ Svg.path [ SAttr.d "M12 3a6 6 0 0 0 9 9 9 9 0 1 1-9-9Z" ] [] ]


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

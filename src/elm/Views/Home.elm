module Views.Home exposing (view)

import Element exposing (Element, alignBottom, alignRight, centerX, column, el, fill, height, maximum, padding, paddingEach, paddingXY, paragraph, row, spacing, text, width, wrappedRow)
import Element.Background as Background
import Element.Border as Border
import Element.Font as Font
import Element.Region as Region
import Helpers exposing (areaOrder, uniqueStrings)
import Html.Attributes as Attr
import Msg exposing (Msg)
import Route
import Theme exposing (Palette)
import Types exposing (..)
import Views.Components exposing (confidenceDots)


view : Palette -> Bool -> SiteData -> Element Msg
view p isMobile data =
    let
        site =
            data.site

        sortedArgs =
            data.arguments
                |> List.sortBy (\a -> ( -a.confidence, a.title ))
                |> List.take 6

        areaCards =
            areaOrder
                |> List.filterMap
                    (\area ->
                        let
                            areaArts =
                                data.articles
                                    |> List.filter (\t -> t.area == area)
                                    |> List.sortBy .title

                            areaArgCount =
                                data.arguments
                                    |> List.filter (\a -> a.area == area)
                                    |> List.length
                        in
                        if List.isEmpty areaArts && areaArgCount == 0 then
                            Nothing

                        else
                            Just (viewAreaCard p area areaArts)
                    )
    in
    column
        [ width (fill |> maximum Theme.maxWidth)
        , centerX
        , paddingEach
            { top =
                if isMobile then
                    44

                else
                    72
            , right =
                if isMobile then
                    16

                else
                    20
            , bottom = 72
            , left =
                if isMobile then
                    16

                else
                    20
            }
        , spacing
            (if isMobile then
                48

             else
                64
            )
        ]
        [ column
            [ width (fill |> maximum 680)
            , centerX
            , spacing 18
            ]
            [ row
                [ centerX
                , spacing 8
                , Theme.fontMono
                , Font.size 12
                , Font.color p.textDim
                ]
                [ text (String.fromInt (List.length data.arguments) ++ " arguments")
                , text "·"
                , text (String.fromInt (List.length data.articles) ++ " articles")
                ]
            , paragraph
                [ Region.heading 1
                , Font.center
                , Font.bold
                , Font.size
                    (if isMobile then
                        30

                     else
                        42
                    )
                , Font.color p.text
                , Element.htmlAttribute (Attr.style "letter-spacing" "-0.03em")
                , Element.htmlAttribute (Attr.style "line-height" "1.14")
                ]
                [ text site.heroTitle ]
            , paragraph
                [ Font.center
                , Font.size
                    (if isMobile then
                        15

                     else
                        17
                    )
                , Font.color p.textMuted
                , Element.htmlAttribute (Attr.style "line-height" "1.6")
                ]
                [ text site.heroSubtitle ]
            , wrappedRow
                [ centerX
                , spacing 10
                , paddingEach { top = 8, right = 0, bottom = 0, left = 0 }
                ]
                [ Theme.primaryLink p { url = "/arguments", label = site.heroPrimaryCta }
                , Theme.secondaryLink p { url = "/articles", label = site.heroSecondaryCta }
                ]
            ]
        , column [ width fill, spacing 18 ]
            [ sectionHeader p "Library by Area" "/articles" "Full directory →"
            , Theme.grid2 isMobile 14 areaCards
            ]
        , column [ width fill, spacing 18 ]
            [ sectionHeader p
                "Core Arguments"
                "/arguments"
                ("All " ++ String.fromInt (List.length data.arguments) ++ " arguments →")
            , Theme.grid2 isMobile 14 (List.map (viewArgPreview p) sortedArgs)
            ]
        ]


sectionHeader : Palette -> String -> String -> String -> Element Msg
sectionHeader p title href linkText =
    row [ width fill, spacing 12 ]
        [ el
            [ Region.heading 2
            , Font.size 19
            , Font.semiBold
            , Font.color p.text
            , Element.htmlAttribute (Attr.style "letter-spacing" "-0.02em")
            ]
            (text title)
        , Element.link
            [ alignRight
            , Font.size 13
            , Font.medium
            , Font.color p.textMuted
            , Theme.transitionAttr
            , Element.mouseOver [ Font.color p.accent ]
            ]
            { url = href, label = text linkText }
        ]


viewAreaCard : Palette -> String -> List ArticleMeta -> Element Msg
viewAreaCard p area areaArts =
    let
        subNames =
            areaArts
                |> List.filterMap
                    (\t ->
                        if String.isEmpty t.subtopic then
                            Nothing

                        else
                            Just t.subtopic
                    )
                |> uniqueStrings
                |> List.sort

        chipLink isMore url label countStr =
            Element.link
                [ paddingXY 9 5
                , Background.color
                    (if isMore then
                        p.accentSoft

                     else
                        p.bgSubtle
                    )
                , Border.width 1
                , Border.color
                    (if isMore then
                        p.accentBorder

                     else
                        p.border
                    )
                , Border.rounded Theme.radiusSm
                , Font.size 12
                , Font.color
                    (if isMore then
                        p.accent

                     else
                        p.textSecondary
                    )
                , Theme.transitionAttr
                , Element.mouseOver
                    [ Background.color p.bgHover
                    , Border.color p.borderStrong
                    , Font.color p.text
                    ]
                ]
                { url = url
                , label =
                    row [ spacing 5 ]
                        ([ text label ]
                            ++ (if String.isEmpty countStr then
                                    []

                                else
                                    [ el [ Theme.fontMono, Font.size 11, Font.color p.textDim ] (text countStr) ]
                               )
                        )
                }

        subChips =
            if not (List.isEmpty subNames) then
                List.map
                    (\sub ->
                        let
                            cnt =
                                areaArts |> List.filter (\t -> t.subtopic == sub) |> List.length
                        in
                        chipLink False (Route.articlesUrl (Just area) (Just sub)) sub (String.fromInt cnt)
                    )
                    subNames

            else
                let
                    preview =
                        List.take 4 areaArts

                    remaining =
                        List.length areaArts - List.length preview
                in
                List.map
                    (\art ->
                        chipLink False ("/articles/" ++ art.id) art.title ""
                    )
                    preview
                    ++ (if remaining > 0 then
                            [ chipLink True
                                (Route.articlesUrl (Just area) Nothing)
                                ("See " ++ String.fromInt remaining ++ " more →")
                                ""
                            ]

                        else
                            []
                       )
    in
    column
        [ width fill
        , height fill
        , Background.color p.bgElevated
        , Border.width 1
        , Border.color p.border
        , Border.rounded Theme.radius
        , padding 18
        , spacing 14
        ]
        [ Element.link
            [ width fill
            , paddingEach { top = 0, right = 0, bottom = 10, left = 0 }
            , Border.widthEach { top = 0, right = 0, bottom = 1, left = 0 }
            , Border.color p.border
            , Theme.transitionAttr
            , Element.mouseOver [ Font.color p.accent ]
            ]
            { url = Route.articlesUrl (Just area) Nothing
            , label =
                row [ width fill, spacing 8 ]
                    [ el [ Font.size 16, Font.semiBold, Font.color p.text ] (text area)
                    , el [ alignRight, Theme.fontMono, Font.size 12, Font.color p.textDim ]
                        (text (String.fromInt (List.length areaArts) ++ " articles"))
                    ]
            }
        , wrappedRow [ width fill, spacing 7 ] subChips
        ]


viewArgPreview : Palette -> Argument -> Element Msg
viewArgPreview p arg =
    Element.link
        [ width fill
        , height fill
        , Background.color p.bgElevated
        , Border.width 1
        , Border.color p.border
        , Border.rounded Theme.radius
        , padding 18
        , Theme.transitionAttr
        , Theme.hoverStyle p
        ]
        { url = "/arguments/" ++ arg.id
        , label =
            column [ width fill, height fill, spacing 10 ]
                [ row [ width fill, spacing 10 ]
                    [ el
                        [ Theme.fontMono
                        , Font.size 11
                        , Font.color p.textDim
                        ]
                        (text arg.area)
                    , el [ alignRight ] (confidenceDots p False arg.confidence)
                    ]
                , paragraph
                    [ Region.heading 3
                    , Font.size 16
                    , Font.semiBold
                    , Font.color p.text
                    , Element.htmlAttribute (Attr.style "letter-spacing" "-0.015em")
                    , Element.htmlAttribute (Attr.style "line-height" "1.35")
                    ]
                    [ text arg.title ]
                , paragraph
                    [ Font.size 14
                    , Font.color p.textMuted
                    , Element.htmlAttribute (Attr.style "line-height" "1.55")
                    ]
                    [ text arg.summary ]
                , row
                    [ alignBottom
                    , paddingEach { top = 4, right = 0, bottom = 0, left = 0 }
                    , spacing 6
                    , Theme.fontMono
                    , Font.size 11
                    , Font.color p.textDim
                    ]
                    ([ text (String.fromInt (List.length arg.premises) ++ " premises") ]
                        ++ (if List.isEmpty arg.definitions then
                                []

                            else
                                [ text "·"
                                , text (String.fromInt (List.length arg.definitions) ++ " definitions")
                                ]
                           )
                    )
                ]
        }

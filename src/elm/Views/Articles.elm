module Views.Articles exposing (detailView, indexView)

import Dict
import Element exposing (Element, alignBottom, alignRight, alignTop, centerX, centerY, column, el, fill, height, inFront, maximum, none, padding, paddingEach, paddingXY, paragraph, px, row, spacing, text, width, wrappedRow)
import Element.Background as Background
import Element.Border as Border
import Element.Font as Font
import Element.Input as Input
import Element.Region as Region
import Helpers exposing (areaOrder, clip, rawHtml, uniqueStrings)
import Html
import Html.Attributes as Attr
import Html.Events as HEvents
import Json.Decode as D
import Msg exposing (Msg(..))
import Route
import Set
import Theme exposing (Palette)
import Types exposing (..)
import Views.Components exposing (connectionsSection)


type alias SubGroup =
    { name : String
    , count : Int
    }


type alias AreaTree =
    { area : String
    , count : Int
    , subgroups : List SubGroup
    , previewArticles : List ArticleMeta
    }


buildTree : List ArticleMeta -> List AreaTree
buildTree items =
    areaOrder
        |> List.filterMap
            (\area ->
                let
                    areaItems =
                        items
                            |> List.filter (\i -> i.area == area)
                            |> List.sortBy .title

                    subNames =
                        areaItems
                            |> List.filterMap
                                (\i ->
                                    if String.isEmpty i.subtopic then
                                        Nothing

                                    else
                                        Just i.subtopic
                                )
                            |> uniqueStrings
                            |> List.sort

                    subgroups =
                        List.map
                            (\sub ->
                                { name = sub
                                , count = areaItems |> List.filter (\i -> i.subtopic == sub) |> List.length
                                }
                            )
                            subNames
                in
                if List.isEmpty areaItems then
                    Nothing

                else
                    Just
                        { area = area
                        , count = List.length areaItems
                        , subgroups = subgroups
                        , previewArticles = List.take 5 areaItems
                        }
            )


indexView : Palette -> Model -> SiteData -> Maybe String -> Maybe String -> Element Msg
indexView p model data selectedArea selectedSub =
    let
        isCompact =
            model.viewport.width < 860

        isMobile =
            model.viewport.width < 680

        items =
            List.sortBy .title data.articles

        tree =
            buildTree items

        q =
            String.trim (String.toLower model.articleQuery)

        isOverview =
            selectedArea == Nothing && String.isEmpty q

        ( breadcrumbText, headingText ) =
            if not (String.isEmpty q) then
                ( "Search · \"" ++ String.trim model.articleQuery ++ "\"", "Search results" )

            else
                case ( selectedArea, selectedSub ) of
                    ( Just area, Just sub ) ->
                        ( area ++ " / " ++ sub, sub )

                    ( Just area, Nothing ) ->
                        ( "Area · " ++ area, area )

                    _ ->
                        ( "Directory · " ++ String.fromInt (List.length items) ++ " articles", data.site.articlesTitle )

        mobileVal =
            case ( selectedArea, selectedSub ) of
                ( Just area, Just sub ) ->
                    "sub::" ++ area ++ "::" ++ sub

                ( Just area, Nothing ) ->
                    "area::" ++ area

                _ ->
                    "overview"

        mobileJumpSelect =
            Element.html
                (Html.div [ Attr.class "yo-select-wrap" ]
                    [ Html.select
                        [ Attr.class "yo-select"
                        , Attr.attribute "aria-label" "Jump to area or subtopic"
                        , HEvents.onInput MobileJumpChanged
                        ]
                        (Html.option [ Attr.value "overview", Attr.selected (mobileVal == "overview") ]
                            [ Html.text ("All Areas (" ++ String.fromInt (List.length items) ++ ")") ]
                            :: List.map
                                (\g ->
                                    let
                                        areaVal =
                                            "area::" ++ g.area
                                    in
                                    Html.optgroup [ Attr.attribute "label" (g.area ++ " (" ++ String.fromInt g.count ++ ")") ]
                                        (Html.option [ Attr.value areaVal, Attr.selected (mobileVal == areaVal) ]
                                            [ Html.text ("All " ++ g.area ++ " (" ++ String.fromInt g.count ++ ")") ]
                                            :: List.map
                                                (\sg ->
                                                    let
                                                        subVal =
                                                            "sub::" ++ g.area ++ "::" ++ sg.name
                                                    in
                                                    Html.option [ Attr.value subVal, Attr.selected (mobileVal == subVal) ]
                                                        [ Html.text ("— " ++ sg.name ++ " (" ++ String.fromInt sg.count ++ ")") ]
                                                )
                                                g.subgroups
                                        )
                                )
                                tree
                        )
                    ]
                )

        searchInput =
            el
                [ width fill
                , inFront
                    (if String.isEmpty model.articleQuery then
                        none

                     else
                        Input.button
                            [ alignRight
                            , centerY
                            , paddingXY 12 8
                            , Font.size 16
                            , Font.color p.textMuted
                            , Element.mouseOver [ Font.color p.text ]
                            , Element.htmlAttribute (Attr.attribute "aria-label" "Clear search")
                            ]
                            { onPress = Just (SetArticleQuery "")
                            , label = text "×"
                            }
                    )
                ]
                (Input.text
                    (Theme.textInputStyle p
                        ++ [ paddingEach { top = 8, right = 34, bottom = 8, left = 12 }
                           , Element.htmlAttribute (Attr.autocomplete False)
                           ]
                    )
                    { onChange = SetArticleQuery
                    , text = model.articleQuery
                    , placeholder =
                        Just
                            (Input.placeholder
                                [ Font.color p.textDim ]
                                (text ("Search all " ++ String.fromInt (List.length items) ++ " articles..."))
                            )
                    , label = Input.labelHidden "Search articles"
                    }
                )

        sortSelect =
            Element.html
                (Html.div [ Attr.class "yo-select-wrap" ]
                    [ Html.select
                        [ Attr.class "yo-select"
                        , Attr.attribute "aria-label" "Sort articles"
                        , HEvents.onInput
                            (\v ->
                                SetArticleSort
                                    (case v of
                                        "za" ->
                                            ArticleZA

                                        "short" ->
                                            ArticleShort

                                        "long" ->
                                            ArticleLong

                                        _ ->
                                            ArticleAZ
                                    )
                            )
                        ]
                        [ Html.option [ Attr.value "az", Attr.selected (model.articleSort == ArticleAZ) ] [ Html.text "A → Z" ]
                        , Html.option [ Attr.value "za", Attr.selected (model.articleSort == ArticleZA) ] [ Html.text "Z → A" ]
                        , Html.option [ Attr.value "short", Attr.selected (model.articleSort == ArticleShort) ] [ Html.text "Shortest first" ]
                        , Html.option [ Attr.value "long", Attr.selected (model.articleSort == ArticleLong) ] [ Html.text "Deepest first" ]
                        ]
                    ]
                )

        viewToggle =
            row
                [ width Element.shrink
                , height (px 40)
                , Background.color p.bgElevated
                , Border.width 1
                , Border.color p.border
                , Border.rounded Theme.radiusSm
                , Element.clip
                , Element.htmlAttribute (Attr.attribute "role" "group")
                , Element.htmlAttribute (Attr.attribute "aria-label" "View density")
                ]
                [ toggleBtn p (model.articleView == ListView) "List" (SetArticleView ListView)
                , el [ width (px 1), height fill, Background.color p.border ] none
                , toggleBtn p (model.articleView == CardView) "Cards" (SetArticleView CardView)
                ]

        controlsBar =
            if isOverview then
                searchInput

            else if isMobile then
                column [ width fill, spacing 8 ]
                    [ searchInput
                    , row [ width fill, spacing 8 ]
                        [ el [ width fill, Element.htmlAttribute (Attr.style "min-width" "0") ] sortSelect
                        , el [ width Element.shrink ] viewToggle
                        ]
                    ]

            else
                row [ width fill, spacing 10 ]
                    [ el [ width fill, Element.htmlAttribute (Attr.style "min-width" "0") ] searchInput
                    , el [ width (px 144) ] sortSelect
                    , el [ width Element.shrink ] viewToggle
                    ]

        mainColumn =
            column
                [ width fill
                , alignTop
                , spacing 20
                , Element.htmlAttribute (Attr.style "min-width" "0")
                ]
                [ column [ width fill, spacing 10 ]
                    ([ column [ width fill, spacing 4 ]
                        [ el [ Theme.fontMono, Font.size 12, Font.color p.textDim ]
                            (text breadcrumbText)
                        , el
                            [ Region.heading 1
                            , Font.size
                                (if isMobile then
                                    26

                                 else
                                    32
                                )
                            , Font.bold
                            , Font.color p.text
                            , Element.htmlAttribute (Attr.style "letter-spacing" "-0.03em")
                            ]
                            (text headingText)
                        ]
                     ]
                        ++ (if isCompact then
                                [ el [ width fill ] mobileJumpSelect ]

                            else
                                []
                           )
                    )
                , controlsBar
                , if isOverview then
                    Theme.grid2 isMobile 14 (List.map (viewOverviewCard p) tree)

                  else
                    viewResults p isMobile model items selectedArea selectedSub q
                ]
    in
    if isCompact then
        el
            [ width (fill |> maximum Theme.maxWidth)
            , centerX
            , paddingEach { top = 24, right = 16, bottom = 72, left = 16 }
            ]
            mainColumn

    else
        row
            [ width (fill |> maximum Theme.maxWidth)
            , centerX
            , paddingEach { top = 36, right = 20, bottom = 72, left = 20 }
            , spacing 28
            ]
            [ column
                [ width (px 248)
                , alignTop
                , spacing 10
                , Element.htmlAttribute (Attr.attribute "aria-label" "Article directory")
                ]
                [ Input.button
                    [ width fill
                    , paddingXY 10 8
                    , Border.rounded Theme.radiusSm
                    , Background.color
                        (if isOverview then
                            p.accentSoft

                         else
                            Element.rgba 0 0 0 0
                        )
                    , Font.color
                        (if isOverview then
                            p.accent

                         else
                            p.textSecondary
                        )
                    , Font.size 13
                    , Font.semiBold
                    , Theme.transitionAttr
                    , Element.mouseOver [ Background.color p.bgSubtle ]
                    ]
                    { onPress = Just (SelectArticleFilter Nothing Nothing)
                    , label =
                        row [ width fill ]
                            [ text "All Areas"
                            , el [ alignRight, Theme.fontMono, Font.size 11, Font.color p.textDim ]
                                (text (String.fromInt (List.length items)))
                            ]
                    }
                , Theme.divider p
                , column [ width fill, spacing 8 ]
                    (List.map (viewSidebarGroup p model selectedArea selectedSub) tree)
                ]
            , mainColumn
            ]


toggleBtn : Palette -> Bool -> String -> Msg -> Element Msg
toggleBtn p isActive label msg =
    Input.button
        [ height fill
        , paddingXY 12 0
        , Background.color
            (if isActive then
                p.accentSoft

             else
                Element.rgba 0 0 0 0
            )
        , Font.color
            (if isActive then
                p.accent

             else
                p.textMuted
            )
        , Font.size 12
        , Font.medium
        , Theme.transitionAttr
        , Element.mouseOver [ Font.color p.text ]
        ]
        { onPress = Just msg
        , label = el [ centerY ] (text label)
        }


viewSidebarGroup : Palette -> Model -> Maybe String -> Maybe String -> AreaTree -> Element Msg
viewSidebarGroup p model selectedArea selectedSub g =
    let
        isAreaActive =
            selectedArea == Just g.area && selectedSub == Nothing

        isCollapsed =
            Set.member g.area model.collapsedAreas && selectedArea /= Just g.area
    in
    column [ width fill, spacing 3 ]
        [ row [ width fill, spacing 4 ]
            [ Input.button
                [ width fill
                , paddingXY 10 6
                , Border.rounded Theme.radiusSm
                , Background.color
                    (if isAreaActive then
                        p.accentSoft

                     else
                        Element.rgba 0 0 0 0
                    )
                , Font.color
                    (if isAreaActive then
                        p.accent

                     else
                        p.textSecondary
                    )
                , Font.size 13
                , Font.medium
                , Theme.transitionAttr
                , Element.mouseOver [ Background.color p.bgSubtle ]
                ]
                { onPress = Just (SelectArticleFilter (Just g.area) Nothing)
                , label =
                    row [ width fill, spacing 6 ]
                        [ paragraph [ width fill ] [ text g.area ]
                        , el [ alignRight, Theme.fontMono, Font.size 11, Font.color p.textDim ]
                            (text (String.fromInt g.count))
                        ]
                }
            , if List.isEmpty g.subgroups then
                none

              else
                Input.button
                    [ width (px 26)
                    , height (px 26)
                    , Border.rounded Theme.radiusSm
                    , Font.color p.textDim
                    , Font.size 11
                    , Theme.transitionAttr
                    , Element.mouseOver [ Background.color p.bgSubtle, Font.color p.text ]
                    , Element.htmlAttribute (Attr.attribute "aria-label" ("Toggle " ++ g.area ++ " subtopics"))
                    ]
                    { onPress = Just (ToggleSidebarArea g.area)
                    , label =
                        el [ centerX, centerY ]
                            (text
                                (if isCollapsed then
                                    "▸"

                                 else
                                    "▾"
                                )
                            )
                    }
            ]
        , if List.isEmpty g.subgroups || isCollapsed then
            none

          else
            column
                [ width fill
                , paddingEach { top = 2, right = 0, bottom = 4, left = 12 }
                , Border.widthEach { top = 0, right = 0, bottom = 0, left = 1 }
                , Border.color p.border
                , spacing 2
                ]
                (List.map
                    (\sg ->
                        let
                            isSubActive =
                                selectedArea == Just g.area && selectedSub == Just sg.name
                        in
                        Input.button
                            [ width fill
                            , paddingXY 9 5
                            , Border.rounded Theme.radiusSm
                            , Background.color
                                (if isSubActive then
                                    p.accentSoft

                                 else
                                    Element.rgba 0 0 0 0
                                )
                            , Font.color
                                (if isSubActive then
                                    p.accent

                                 else
                                    p.textMuted
                                )
                            , Font.size 12
                            , Theme.transitionAttr
                            , Element.mouseOver
                                [ Background.color p.bgSubtle
                                , Font.color p.text
                                ]
                            ]
                            { onPress = Just (SelectArticleFilter (Just g.area) (Just sg.name))
                            , label =
                                row [ width fill, spacing 6 ]
                                    [ paragraph [ width fill ] [ text sg.name ]
                                    , el [ alignRight, Theme.fontMono, Font.size 11, Font.color p.textDim ]
                                        (text (String.fromInt sg.count))
                                    ]
                            }
                    )
                    g.subgroups
                )
        ]


viewOverviewCard : Palette -> AreaTree -> Element Msg
viewOverviewCard p g =
    column
        [ width fill
        , height fill
        , Background.color p.bgElevated
        , Border.width 1
        , Border.color p.border
        , Border.rounded Theme.radius
        , padding 16
        , spacing 10
        ]
        [ Input.button
            [ width fill
            , paddingEach { top = 2, right = 4, bottom = 10, left = 4 }
            , Border.widthEach { top = 0, right = 0, bottom = 1, left = 0 }
            , Border.color p.border
            , Theme.transitionAttr
            , Element.mouseOver [ Font.color p.accent ]
            ]
            { onPress = Just (SelectArticleFilter (Just g.area) Nothing)
            , label =
                row [ width fill, spacing 8 ]
                    [ el [ Region.heading 2, Font.size 16, Font.semiBold, Font.color p.text ]
                        (text g.area)
                    , el [ alignRight, Theme.fontMono, Font.size 12, Font.color p.textDim ]
                        (text (String.fromInt g.count ++ " →"))
                    ]
            }
        , if not (List.isEmpty g.subgroups) then
            column [ width fill, spacing 2 ]
                (List.map
                    (\sg ->
                        Input.button
                            [ width fill
                            , paddingXY 8 7
                            , Border.rounded Theme.radiusSm
                            , Font.size 13
                            , Font.color p.textSecondary
                            , Theme.transitionAttr
                            , Element.mouseOver [ Background.color p.bgHover, Font.color p.text ]
                            ]
                            { onPress = Just (SelectArticleFilter (Just g.area) (Just sg.name))
                            , label =
                                row [ width fill, spacing 8 ]
                                    [ paragraph [ width fill ] [ text sg.name ]
                                    , el [ alignRight, Theme.fontMono, Font.size 11, Font.color p.textDim ]
                                        (text (String.fromInt sg.count))
                                    ]
                            }
                    )
                    g.subgroups
                )

          else
            let
                remaining =
                    g.count - List.length g.previewArticles
            in
            column [ width fill, spacing 2 ]
                (List.map
                    (\art ->
                        Element.link
                            [ width fill
                            , paddingXY 8 7
                            , Border.rounded Theme.radiusSm
                            , Font.size 13
                            , Font.color p.textSecondary
                            , Theme.transitionAttr
                            , Element.mouseOver [ Background.color p.bgHover, Font.color p.text ]
                            ]
                            { url = "/articles/" ++ art.id
                            , label =
                                row [ width fill, spacing 8 ]
                                    [ paragraph [ width fill ] [ text art.title ]
                                    , el [ alignRight, Theme.fontMono, Font.size 11, Font.color p.textDim ]
                                        (text (String.fromInt art.mins ++ "m"))
                                    ]
                            }
                    )
                    g.previewArticles
                    ++ (if remaining > 0 then
                            [ Input.button
                                [ width fill
                                , paddingXY 8 8
                                , Border.rounded Theme.radiusSm
                                , Font.size 13
                                , Font.medium
                                , Font.color p.accent
                                , Theme.transitionAttr
                                , Element.mouseOver [ Background.color p.accentSoft ]
                                ]
                                { onPress = Just (SelectArticleFilter (Just g.area) Nothing)
                                , label =
                                    row [ width fill ]
                                        [ text ("See " ++ String.fromInt remaining ++ " more")
                                        , el [ alignRight ] (text "→")
                                        ]
                                }
                            ]

                        else
                            []
                       )
                )
        ]


viewResults : Palette -> Bool -> Model -> List ArticleMeta -> Maybe String -> Maybe String -> String -> Element Msg
viewResults p isMobile model items selectedArea selectedSub q =
    let
        filtered =
            items
                |> List.filter
                    (\i ->
                        let
                            areaOk =
                                case selectedArea of
                                    Just area ->
                                        i.area == area

                                    Nothing ->
                                        True

                            subOk =
                                case selectedSub of
                                    Just sub ->
                                        i.subtopic == sub

                                    Nothing ->
                                        True

                            queryOk =
                                if String.isEmpty q then
                                    True

                                else
                                    let
                                        blob =
                                            String.toLower
                                                (String.join " "
                                                    ([ i.title, i.area, i.subtopic, i.section, i.bottomLine ] ++ i.tags)
                                                )
                                    in
                                    String.contains q blob
                        in
                        areaOk && subOk && queryOk
                    )

        sorted =
            case model.articleSort of
                ArticleAZ ->
                    List.sortBy .title filtered

                ArticleZA ->
                    filtered |> List.sortBy .title |> List.reverse

                ArticleShort ->
                    List.sortBy (\i -> ( i.mins, i.title )) filtered

                ArticleLong ->
                    List.sortBy (\i -> ( -i.mins, i.title )) filtered

        hasQuery =
            not (String.isEmpty q)
    in
    if List.isEmpty sorted then
        Theme.emptyState p "No articles match your filter."

    else
        case ( selectedArea, selectedSub, hasQuery ) of
            ( Just area, Nothing, False ) ->
                let
                    subNames =
                        sorted
                            |> List.filterMap
                                (\i ->
                                    if String.isEmpty i.subtopic then
                                        Nothing

                                    else
                                        Just i.subtopic
                                )
                            |> uniqueStrings
                            |> List.sort

                    subKeys =
                        List.map (\sub -> area ++ "::" ++ sub) subNames

                    allSubsCollapsed =
                        List.all (\k -> Set.member k model.collapsedArticleSubs) subKeys
                in
                if List.isEmpty subNames then
                    renderArticleCollection p isMobile model.articleView False sorted

                else
                    column [ width fill, spacing 16 ]
                        ((if List.length subNames >= 2 then
                            [ row [ width fill ]
                                [ el [ alignRight ]
                                    (Theme.subtleButton p
                                        { onPress = Just (ToggleAllArticleSubs subKeys)
                                        , label =
                                            text
                                                (if allSubsCollapsed then
                                                    "Expand all"

                                                 else
                                                    "Collapse all"
                                                )
                                        }
                                    )
                                ]
                            ]

                          else
                            []
                         )
                            ++ List.map
                                (\sub ->
                                    let
                                        subKey =
                                            area ++ "::" ++ sub

                                        isCollapsed =
                                            Set.member subKey model.collapsedArticleSubs

                                        subItems =
                                            List.filter (\i -> i.subtopic == sub) sorted
                                    in
                                    column [ width fill, spacing 10 ]
                                        [ Input.button
                                            [ width fill
                                            , paddingXY 10 9
                                            , Border.widthEach { top = 0, right = 0, bottom = 1, left = 0 }
                                            , Border.color p.border
                                            , Border.rounded Theme.radiusSm
                                            , Theme.transitionAttr
                                            , Element.mouseOver [ Background.color p.bgSubtle ]
                                            , Element.htmlAttribute (Attr.attribute "aria-expanded" (if isCollapsed then "false" else "true"))
                                            ]
                                            { onPress = Just (ToggleArticleSubGroup subKey)
                                            , label =
                                                row [ width fill, spacing 10 ]
                                                    [ el [ Theme.fontMono, Font.size 12, Font.color p.textDim ]
                                                        (text
                                                            (if isCollapsed then
                                                                "▸"

                                                             else
                                                                "▾"
                                                            )
                                                        )
                                                    , el [ Region.heading 2, Font.size 15, Font.semiBold, Font.color p.text ]
                                                        (text sub)
                                                    , el [ alignRight, Theme.fontMono, Font.size 12, Font.color p.textDim ]
                                                        (text (String.fromInt (List.length subItems)))
                                                    ]
                                            }
                                        , if isCollapsed then
                                            none

                                          else
                                            renderWithSections p isMobile model subKey subItems
                                        ]
                                )
                                subNames
                        )

            ( Just area, Just sub, False ) ->
                renderWithSections p isMobile model (area ++ "::" ++ sub) sorted

            _ ->
                renderArticleCollection p isMobile model.articleView hasQuery sorted


renderWithSections : Palette -> Bool -> Model -> String -> List ArticleMeta -> Element Msg
renderWithSections p isMobile model keyPrefix list =
    let
        sectionNames =
            list
                |> List.filterMap
                    (\i ->
                        if String.isEmpty i.section then
                            Nothing

                        else
                            Just i.section
                    )
                |> uniqueStrings
                |> List.sort

        topLevel =
            List.filter (\i -> String.isEmpty i.section) list
    in
    if List.isEmpty sectionNames then
        renderArticleCollection p isMobile model.articleView False list

    else
        column [ width fill, spacing 16 ]
            ((if List.isEmpty topLevel then
                []

              else
                [ renderArticleCollection p isMobile model.articleView False topLevel ]
             )
                ++ List.map
                    (\sec ->
                        let
                            secKey =
                                keyPrefix ++ "::sec::" ++ sec

                            isCollapsed =
                                Set.member secKey model.collapsedArticleSubs

                            secItems =
                                List.filter (\i -> i.section == sec) list
                        in
                        column [ width fill, spacing 10 ]
                            [ Input.button
                                [ width fill
                                , paddingXY 10 8
                                , Border.widthEach { top = 0, right = 0, bottom = 1, left = 0 }
                                , Border.color p.border
                                , Border.rounded Theme.radiusSm
                                , Theme.transitionAttr
                                , Element.mouseOver [ Background.color p.bgSubtle ]
                                , Element.htmlAttribute (Attr.attribute "aria-expanded" (if isCollapsed then "false" else "true"))
                                ]
                                { onPress = Just (ToggleArticleSubGroup secKey)
                                , label =
                                    row [ width fill, spacing 10 ]
                                        [ el [ Theme.fontMono, Font.size 11, Font.color p.textDim ]
                                            (text
                                                (if isCollapsed then
                                                    "▸"

                                                 else
                                                    "▾"
                                                )
                                            )
                                        , el
                                            [ Theme.fontMono
                                            , Font.size 12
                                            , Font.semiBold
                                            , Font.color p.accent
                                            , Element.htmlAttribute (Attr.style "text-transform" "uppercase")
                                            , Element.htmlAttribute (Attr.style "letter-spacing" "0.05em")
                                            ]
                                            (text sec)
                                        , el [ alignRight, Theme.fontMono, Font.size 11, Font.color p.textDim ]
                                            (text (String.fromInt (List.length secItems)))
                                        ]
                                }
                            , if isCollapsed then
                                none

                              else
                                renderArticleCollection p isMobile model.articleView False secItems
                            ]
                    )
                    sectionNames
            )


renderArticleCollection : Palette -> Bool -> ArticleViewMode -> Bool -> List ArticleMeta -> Element Msg
renderArticleCollection p isMobile mode showAreaLabel list =
    case mode of
        CardView ->
            Theme.grid2 isMobile 12 (List.map (viewArticleCard p) list)

        ListView ->
            column
                [ width fill
                , Background.color p.bgElevated
                , Border.width 1
                , Border.color p.border
                , Border.rounded Theme.radius
                , Element.htmlAttribute (Attr.style "overflow" "hidden")
                ]
                (List.indexedMap (viewArticleRow p isMobile showAreaLabel) list)


viewArticleRow : Palette -> Bool -> Bool -> Int -> ArticleMeta -> Element Msg
viewArticleRow p isMobile showAreaLabel idx item =
    Element.link
        [ width fill
        , paddingXY
            (if isMobile then
                12

             else
                16
            )
            12
        , Border.widthEach
            { top =
                if idx == 0 then
                    0

                else
                    1
            , right = 0
            , bottom = 0
            , left = 0
            }
        , Border.color p.border
        , Theme.transitionAttr
        , Element.mouseOver [ Background.color p.bgHover ]
        ]
        { url = "/articles/" ++ item.id
        , label =
            row [ width fill, spacing 14 ]
                [ column [ width fill, spacing 4 ]
                    [ paragraph [ Font.size 14, Font.medium, Font.color p.text ]
                        [ text item.title ]
                    , if String.isEmpty item.bottomLine then
                        none

                      else
                        paragraph
                            [ Font.size 13
                            , Font.color p.textMuted
                            , Element.htmlAttribute (Attr.style "line-height" "1.45")
                            ]
                            [ text (clip 145 item.bottomLine) ]
                    ]
                , row [ alignRight, alignTop, spacing 10, paddingEach { top = 2, right = 0, bottom = 0, left = 0 } ]
                    ((if showAreaLabel && not isMobile then
                        [ el [ Theme.fontMono, Font.size 11, Font.color p.textDim ]
                            (text
                                (if String.isEmpty item.subtopic then
                                    item.area

                                 else
                                    item.subtopic
                                )
                            )
                        ]

                      else
                        []
                     )
                        ++ [ el [ Theme.fontMono, Font.size 11, Font.color p.textDim ]
                                (text (String.fromInt item.mins ++ "m"))
                           ]
                    )
                ]
        }


viewArticleCard : Palette -> ArticleMeta -> Element Msg
viewArticleCard p item =
    Element.link
        [ width fill
        , height fill
        , Background.color p.bgElevated
        , Border.width 1
        , Border.color p.border
        , Border.rounded Theme.radius
        , padding 16
        , Theme.transitionAttr
        , Theme.hoverStyle p
        ]
        { url = "/articles/" ++ item.id
        , label =
            column [ width fill, height fill, spacing 8 ]
                [ row [ width fill, spacing 10 ]
                    [ paragraph
                        [ Region.heading 3
                        , width fill
                        , Font.size 15
                        , Font.semiBold
                        , Font.color p.text
                        , Element.htmlAttribute (Attr.style "line-height" "1.35")
                        ]
                        [ text item.title ]
                    , el [ alignRight, alignTop, Theme.fontMono, Font.size 11, Font.color p.textDim ]
                        (text (String.fromInt item.mins ++ "m"))
                    ]
                , paragraph
                    [ Font.size 13
                    , Font.color p.textMuted
                    , Element.htmlAttribute (Attr.style "line-height" "1.5")
                    ]
                    [ text (clip 145 item.bottomLine) ]
                , if String.isEmpty item.subtopic then
                    none

                  else
                    el [ alignBottom, Theme.fontMono, Font.size 11, Font.color p.textDim ]
                        (text item.subtopic)
                ]
        }


detailView : Palette -> Bool -> Model -> SiteData -> String -> Element Msg
detailView p isMobile model data slug =
    let
        maybeMeta =
            data.articles
                |> List.filter (\a -> a.id == slug)
                |> List.head
    in
    case maybeMeta of
        Nothing ->
            Theme.notFoundView p
                { title = "Article not found"
                , body = "That article link does not exist."
                , backUrl = "/articles"
                , backLabel = "← Back to Articles"
                }

        Just entry ->
            let
                siblings =
                    if String.isEmpty entry.subtopic then
                        []

                    else
                        data.articles
                            |> List.filter (\a -> a.area == entry.area && a.subtopic == entry.subtopic)
                            |> List.sortBy .title

                ( prevSib, nextSib ) =
                    findNeighbors entry.id siblings

                bodyState =
                    Dict.get slug model.articleBodies
                        |> Maybe.withDefault Loading
            in
            column
                [ width (fill |> maximum Theme.readingWidth)
                , centerX
                , Element.htmlAttribute (Attr.id "top")
                , paddingEach
                    { top =
                        if isMobile then
                            24

                        else
                            40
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
                , spacing 22
                ]
                [ if isMobile then
                    column [ width fill, spacing 6 ]
                        [ wrappedRow
                            [ width fill
                            , spacing 7
                            , Theme.fontMono
                            , Font.size 12
                            , Font.color p.textDim
                            , Element.htmlAttribute (Attr.attribute "aria-label" "Breadcrumb")
                            ]
                            ([ Element.link [ Element.mouseOver [ Font.color p.text ] ]
                                { url = "/articles", label = text "Articles" }
                             , text "/"
                             , Element.link [ Element.mouseOver [ Font.color p.text ] ]
                                { url = Route.articlesUrl (Just entry.area) Nothing, label = text entry.area }
                             ]
                                ++ (if String.isEmpty entry.subtopic then
                                        []

                                    else
                                        [ text "/"
                                        , Element.link [ Element.mouseOver [ Font.color p.text ] ]
                                            { url = Route.articlesUrl (Just entry.area) (Just entry.subtopic)
                                            , label = text entry.subtopic
                                            }
                                        ]
                                   )
                            )
                        , el [ Theme.fontMono, Font.size 12, Font.color p.textDim ]
                            (text (String.fromInt entry.mins ++ " min read"))
                        ]

                  else
                    row [ width fill, spacing 12 ]
                        [ wrappedRow
                            [ width fill
                            , spacing 7
                            , Theme.fontMono
                            , Font.size 12
                            , Font.color p.textDim
                            , Element.htmlAttribute (Attr.attribute "aria-label" "Breadcrumb")
                            ]
                            ([ Element.link [ Element.mouseOver [ Font.color p.text ] ]
                                { url = "/articles", label = text "Articles" }
                             , text "/"
                             , Element.link [ Element.mouseOver [ Font.color p.text ] ]
                                { url = Route.articlesUrl (Just entry.area) Nothing, label = text entry.area }
                             ]
                                ++ (if String.isEmpty entry.subtopic then
                                        []

                                    else
                                        [ text "/"
                                        , Element.link [ Element.mouseOver [ Font.color p.text ] ]
                                            { url = Route.articlesUrl (Just entry.area) (Just entry.subtopic)
                                            , label = text entry.subtopic
                                            }
                                        ]
                                   )
                            )
                        , el [ alignRight, width Element.shrink, Theme.fontMono, Font.size 12, Font.color p.textDim ]
                            (text (String.fromInt entry.mins ++ " min read"))
                        ]
                , paragraph
                    [ Region.heading 1
                    , Font.size
                        (if isMobile then
                            26

                         else
                            34
                        )
                    , Font.bold
                    , Font.color p.text
                    , Element.htmlAttribute (Attr.style "letter-spacing" "-0.03em")
                    , Element.htmlAttribute (Attr.style "line-height" "1.18")
                    ]
                    [ text entry.title ]
                , if String.isEmpty entry.bottomLine then
                    none

                  else
                    column
                        [ width fill
                        , Background.color p.bgElevated
                        , Border.width 1
                        , Border.color p.border
                        , Border.rounded Theme.radius
                        , padding 16
                        , spacing 6
                        ]
                        [ el
                            [ Theme.fontMono
                            , Font.size 11
                            , Font.semiBold
                            , Font.color p.accent
                            , Element.htmlAttribute (Attr.style "text-transform" "uppercase")
                            , Element.htmlAttribute (Attr.style "letter-spacing" "0.06em")
                            ]
                            (text "Bottom line")
                        , paragraph
                            [ Font.size 15
                            , Font.color p.textSecondary
                            , Element.htmlAttribute (Attr.style "line-height" "1.6")
                            ]
                            [ text entry.bottomLine ]
                        ]
                , case bodyState of
                    Loading ->
                        Theme.skeletonBlock p 320

                    Failure err ->
                        Theme.emptyState p ("Could not load article: " ++ err)

                    Success body ->
                        let
                            tocHeadings =
                                List.filter (\h -> h.depth == 2) body.headings
                        in
                        column [ width fill, spacing 20 ]
                            [ if List.length tocHeadings >= 3 then
                                viewToc p model.tocOpen tocHeadings

                              else
                                none
                            , el [ width fill ] (Element.html (rawHtml "prose" body.bodyHtml))
                            ]
                , connectionsSection p isMobile entry.outgoing entry.incoming
                , viewSiblingNav p isMobile entry.subtopic prevSib nextSib
                , if entry.mins >= 3 then
                    el [ centerX, paddingEach { top = 8, right = 0, bottom = 0, left = 0 } ]
                        (Input.button
                            [ Font.size 13
                            , Font.color p.textMuted
                            , Element.mouseOver [ Font.color p.accent ]
                            ]
                            { onPress = Just (ScrollToSection "")
                            , label = text "↑ Back to top"
                            }
                        )

                  else
                    none
                ]


viewToc : Palette -> Bool -> List Heading -> Element Msg
viewToc p isOpen headings =
    column
        [ width fill
        , Background.color p.bgElevated
        , Border.width 1
        , Border.color p.border
        , Border.rounded Theme.radius
        , Element.htmlAttribute (Attr.style "overflow" "hidden")
        ]
        [ Input.button
            [ width fill
            , paddingXY 14 11
            , Font.size 13
            , Font.medium
            , Font.color p.textSecondary
            , Theme.transitionAttr
            , Element.mouseOver [ Background.color p.bgHover ]
            , Element.htmlAttribute (Attr.attribute "aria-expanded" (if isOpen then "true" else "false"))
            ]
            { onPress = Just ToggleToc
            , label =
                row [ width fill, spacing 8 ]
                    [ el [ Theme.fontMono, Font.size 11, Font.color p.textDim ]
                        (text
                            (if isOpen then
                                "▾"

                             else
                                "▸"
                            )
                        )
                    , text ("On this page (" ++ String.fromInt (List.length headings) ++ " sections)")
                    ]
            }
        , if not isOpen then
            none

          else
            column
                [ width fill
                , paddingEach { top = 6, right = 14, bottom = 12, left = 14 }
                , Border.widthEach { top = 1, right = 0, bottom = 0, left = 0 }
                , Border.color p.border
                , spacing 4
                ]
                (List.indexedMap
                    (\idx h ->
                        Element.link
                            [ width fill
                            , paddingXY 6 5
                            , Border.rounded Theme.radiusSm
                            , Font.size 13
                            , Font.color p.textMuted
                            , Theme.transitionAttr
                            , Element.mouseOver [ Background.color p.bgHover, Font.color p.text ]
                            , Element.htmlAttribute (HEvents.preventDefaultOn "click" (D.succeed ( ScrollToSection h.slug, True )))
                            ]
                            { url = "#" ++ h.slug
                            , label =
                                row [ spacing 8 ]
                                    [ el [ Theme.fontMono, Font.size 11, Font.color p.textDim ]
                                        (text (String.fromInt (idx + 1) ++ "."))
                                    , paragraph [ width fill ] [ text h.text ]
                                    ]
                            }
                    )
                    headings
                )
        ]


findNeighbors : String -> List ArticleMeta -> ( Maybe ArticleMeta, Maybe ArticleMeta )
findNeighbors targetId list =
    let
        go prev remaining =
            case remaining of
                [] ->
                    ( Nothing, Nothing )

                curr :: rest ->
                    if curr.id == targetId then
                        ( prev, List.head rest )

                    else
                        go (Just curr) rest
    in
    go Nothing list


viewSiblingNav : Palette -> Bool -> String -> Maybe ArticleMeta -> Maybe ArticleMeta -> Element Msg
viewSiblingNav p isMobile sub prevSib nextSib =
    if prevSib == Nothing && nextSib == Nothing then
        none

    else
        let
            card dirLabel art alignR =
                Element.link
                    [ width fill
                    , height fill
                    , Background.color p.bgElevated
                    , Border.width 1
                    , Border.color p.border
                    , Border.rounded Theme.radius
                    , padding 14
                    , Theme.transitionAttr
                    , Theme.hoverStyle p
                    ]
                    { url = "/articles/" ++ art.id
                    , label =
                        column
                            [ width fill
                            , spacing 4
                            , if alignR then
                                Font.alignRight

                              else
                                Font.alignLeft
                            ]
                            [ el
                                [ Theme.fontMono
                                , Font.size 11
                                , Font.color p.textDim
                                , if alignR then
                                    alignRight

                                  else
                                    Element.alignLeft
                                ]
                                (text dirLabel)
                            , paragraph
                                [ Font.size 14
                                , Font.medium
                                , Font.color p.text
                                , if alignR then
                                    Font.alignRight

                                  else
                                    Font.alignLeft
                                ]
                                [ text art.title ]
                            ]
                    }

            prevEl =
                case prevSib of
                    Just pr ->
                        card ("← Previous in " ++ sub) pr False

                    Nothing ->
                        none

            nextEl =
                case nextSib of
                    Just nx ->
                        card ("Next in " ++ sub ++ " →") nx True

                    Nothing ->
                        none
        in
        el
            [ width fill
            , paddingEach { top = 24, right = 0, bottom = 0, left = 0 }
            , Element.htmlAttribute (Attr.attribute "aria-label" ("More in " ++ sub))
            ]
            (if isMobile then
                column [ width fill, spacing 10 ]
                    (List.filter (\x -> x /= none) [ prevEl, nextEl ])

             else
                row [ width fill, spacing 12 ]
                    [ el [ width fill, height fill ] prevEl
                    , el [ width fill, height fill ] nextEl
                    ]
            )

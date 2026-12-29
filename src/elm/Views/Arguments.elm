module Views.Arguments exposing (detailView, indexView)

import Dict
import Element exposing (Element, alignRight, alignTop, centerX, centerY, column, el, fill, height, inFront, maximum, none, padding, paddingEach, paddingXY, paragraph, px, row, spacing, text, width, wrappedRow)
import Element.Background as Background
import Element.Border as Border
import Element.Font as Font
import Element.Input as Input
import Element.Region as Region
import Helpers
    exposing
        ( areaIndex
        , areaOrder
        , confidenceLabel
        , formatDisplayFormula
        , frameworkIds
        , isExternalHref
        , sentienceBranchIds
        , wildBranchIds
        )
import Html
import Html.Attributes as Attr
import Html.Events as HEvents
import Msg exposing (Msg(..))
import Route
import Set
import Theme exposing (Palette)
import Types exposing (..)
import Views.Components exposing (confidenceDots, connectionsSection)


indexView : Palette -> Bool -> Model -> SiteData -> Maybe String -> Element Msg
indexView p isMobile model data selectedArea =
    let
        site =
            data.site

        argById =
            data.arguments
                |> List.map (\a -> ( a.id, a ))
                |> Dict.fromList

        areas =
            areaOrder
                |> List.filter (\area -> List.any (\a -> a.area == area) data.arguments)

        q =
            String.trim (String.toLower model.argQuery)

        matchesQuery arg =
            if String.isEmpty q then
                True

            else
                let
                    blob =
                        String.toLower
                            (String.join " "
                                ([ arg.title
                                 , arg.area
                                 , arg.summary
                                 , arg.conclusion.text
                                 , arg.conclusion.formal
                                 ]
                                    ++ List.map (\d -> d.symbol ++ " " ++ d.meaning) arg.definitions
                                    ++ List.map (\pr -> pr.text ++ " " ++ pr.formal) arg.premises
                                )
                            )
                in
                String.contains q blob

        filtered =
            data.arguments
                |> List.filter
                    (\arg ->
                        let
                            areaOk =
                                case selectedArea of
                                    Just area ->
                                        arg.area == area

                                    Nothing ->
                                        True
                        in
                        areaOk && matchesQuery arg
                    )

        sorted =
            case model.argSort of
                SortByArea ->
                    List.sortBy (\a -> ( areaIndex a.area, -a.confidence, a.title )) filtered

                SortByConfidence ->
                    List.sortBy (\a -> ( -a.confidence, a.title )) filtered

                SortByAlpha ->
                    List.sortBy .title filtered

                SortByPremises ->
                    List.sortBy (\a -> ( List.length a.premises, -a.confidence, a.title )) filtered

        canEmbedFramework =
            String.isEmpty q
                && model.argSort
                == SortByArea
                && (selectedArea == Nothing || selectedArea == Just "Ethics & Society")

        showTreeEmbedded =
            canEmbedFramework && model.showFrameworkTree

        presentAreas =
            areaOrder
                |> List.filter (\area -> List.any (\a -> a.area == area) sorted)

        showGroupCollapseAll =
            model.argSort == SortByArea && selectedArea == Nothing && List.length presentAreas >= 2

        allAreasCollapsed =
            List.all (\a -> Set.member a model.collapsedArgAreas) presentAreas

        sortSelect =
            Element.html
                (Html.div [ Attr.class "yo-select-wrap" ]
                    [ Html.select
                        [ Attr.class "yo-select"
                        , Attr.attribute "aria-label" "Sort arguments"
                        , HEvents.onInput
                            (\v ->
                                SetArgSort
                                    (case v of
                                        "confidence" ->
                                            SortByConfidence

                                        "alpha" ->
                                            SortByAlpha

                                        "premises" ->
                                            SortByPremises

                                        _ ->
                                            SortByArea
                                    )
                            )
                        ]
                        [ Html.option [ Attr.value "area", Attr.selected (model.argSort == SortByArea) ] [ Html.text "By Area" ]
                        , Html.option [ Attr.value "confidence", Attr.selected (model.argSort == SortByConfidence) ] [ Html.text "Confidence" ]
                        , Html.option [ Attr.value "alpha", Attr.selected (model.argSort == SortByAlpha) ] [ Html.text "Alphabetical" ]
                        , Html.option [ Attr.value "premises", Attr.selected (model.argSort == SortByPremises) ] [ Html.text "Premises" ]
                        ]
                    ]
                )

        mobileAreaSelect =
            Element.html
                (Html.div [ Attr.class "yo-select-wrap" ]
                    [ Html.select
                        [ Attr.class "yo-select"
                        , Attr.attribute "aria-label" "Filter arguments by area"
                        , HEvents.onInput
                            (\v ->
                                if String.isEmpty v then
                                    SelectArgArea Nothing

                                else
                                    SelectArgArea (Just v)
                            )
                        ]
                        (Html.option [ Attr.value "", Attr.selected (selectedArea == Nothing) ]
                            [ Html.text ("All Areas (" ++ String.fromInt (List.length data.arguments) ++ ")") ]
                            :: List.map
                                (\area ->
                                    let
                                        cnt =
                                            data.arguments |> List.filter (\a -> a.area == area) |> List.length
                                    in
                                    Html.option [ Attr.value area, Attr.selected (selectedArea == Just area) ]
                                        [ Html.text (area ++ " (" ++ String.fromInt cnt ++ ")") ]
                                )
                                areas
                        )
                    ]
                )

        searchInput =
            el
                [ width fill
                , inFront
                    (if String.isEmpty model.argQuery then
                        none

                     else
                        Input.button
                            [ alignRight
                            , centerY
                            , paddingXY 12 8
                            , Font.size 16
                            , Font.color p.textMuted
                            , Element.mouseOver [ Font.color p.text ]
                            , Element.htmlAttribute (Attr.attribute "aria-label" "Clear filter")
                            ]
                            { onPress = Just (SetArgQuery "")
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
                    { onChange = SetArgQuery
                    , text = model.argQuery
                    , placeholder =
                        Just
                            (Input.placeholder
                                [ Font.color p.textDim ]
                                (text "Search titles, summaries, or defined terms...")
                            )
                    , label = Input.labelHidden "Search arguments"
                    }
                )

        controlsSection =
            if isMobile then
                column [ width fill, spacing 10 ]
                    [ searchInput
                    , row [ width fill, spacing 8 ]
                        [ el [ width fill ] mobileAreaSelect
                        , el [ width fill ] sortSelect
                        ]
                    ]

            else
                column [ width fill, spacing 14 ]
                    [ row [ width fill, spacing 14 ]
                        [ el [ width fill, Element.htmlAttribute (Attr.style "min-width" "0") ] searchInput
                        , row [ width Element.shrink, spacing 8, centerY ]
                            [ el [ Font.size 13, Font.color p.textDim ] (text "Sort:")
                            , el [ width (px 146) ] sortSelect
                            ]
                        ]
                    , wrappedRow
                        [ centerX
                        , spacing 7
                        , Element.htmlAttribute (Attr.attribute "role" "tablist")
                        , Element.htmlAttribute (Attr.attribute "aria-label" "Filter arguments by area")
                        ]
                        (Theme.pillButton p
                            (selectedArea == Nothing)
                            { onPress = Just (SelectArgArea Nothing)
                            , label =
                                row [ spacing 6 ]
                                    [ text "All"
                                    , el [ Theme.fontMono, Font.size 11, Font.color p.textDim ]
                                        (text (String.fromInt (List.length data.arguments)))
                                    ]
                            }
                            :: List.map
                                (\area ->
                                    let
                                        cnt =
                                            data.arguments |> List.filter (\a -> a.area == area) |> List.length
                                    in
                                    Theme.pillButton p
                                        (selectedArea == Just area)
                                        { onPress = Just (SelectArgArea (Just area))
                                        , label =
                                            row [ spacing 6 ]
                                                [ text area
                                                , el [ Theme.fontMono, Font.size 11, Font.color p.textDim ]
                                                    (text (String.fromInt cnt))
                                                ]
                                        }
                                )
                                areas
                        )
                    ]

        listContent =
            if List.isEmpty sorted then
                [ Theme.emptyState p "No arguments match that filter." ]

            else if model.argSort == SortByArea then
                renderGroupedByArea p isMobile model.collapsedArgAreas selectedArea showTreeEmbedded canEmbedFramework argById presentAreas sorted

            else
                List.map (viewArgCard p isMobile (selectedArea == Nothing)) sorted
    in
    column
        [ width (fill |> maximum Theme.argsWidth)
        , centerX
        , paddingEach
            { top =
                if isMobile then
                    28

                else
                    44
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
        [ column [ width fill, spacing 8 ]
            ([ el [ Theme.fontMono, Font.size 12, Font.color p.textDim ]
                (text (String.fromInt (List.length data.arguments) ++ " arguments"))
             , el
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
                ]
                (text site.argumentsTitle)
             ]
                ++ (if String.isEmpty (String.trim site.argumentsSubtitle) then
                        []

                    else
                        [ paragraph [ Font.size 15, Font.color p.textMuted ] [ text site.argumentsSubtitle ] ]
                   )
            )
        , controlsSection
        , if showGroupCollapseAll then
            row [ width fill ]
                [ el [ alignRight ]
                    (Theme.subtleButton p
                        { onPress = Just (ToggleAllArgAreas presentAreas)
                        , label =
                            text
                                (if allAreasCollapsed then
                                    "Expand all"

                                 else
                                    "Collapse all"
                                )
                        }
                    )
                ]

          else
            none
        , column [ width fill, spacing 12 ] listContent
        ]


renderGroupedByArea :
    Palette
    -> Bool
    -> Set.Set String
    -> Maybe String
    -> Bool
    -> Bool
    -> Dict.Dict String Argument
    -> List String
    -> List Argument
    -> List (Element Msg)
renderGroupedByArea p isMobile collapsedArgAreas selectedArea showTreeEmbedded canEmbedFramework argById presentAreas sorted =
    let
        renderArea area =
            let
                areaArgs =
                    List.filter (\a -> a.area == area) sorted

                isCollapsed =
                    selectedArea == Nothing && Set.member area collapsedArgAreas

                headerNode =
                    if selectedArea == Nothing then
                        [ Input.button
                            [ width fill
                            , paddingXY 10 10
                            , Border.widthEach { top = 0, right = 0, bottom = 1, left = 0 }
                            , Border.color p.border
                            , Border.rounded Theme.radiusSm
                            , Theme.transitionAttr
                            , Element.mouseOver [ Background.color p.bgSubtle ]
                            , Element.htmlAttribute (Attr.attribute "aria-expanded" (if isCollapsed then "false" else "true"))
                            ]
                            { onPress = Just (ToggleArgAreaGroup area)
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
                                    , el
                                        [ Font.size 14
                                        , Font.semiBold
                                        , Font.color p.textSecondary
                                        ]
                                        (text area)
                                    , el
                                        [ alignRight
                                        , Theme.fontMono
                                        , Font.size 12
                                        , Font.color p.textDim
                                        ]
                                        (text (String.fromInt (List.length areaArgs)))
                                    ]
                            }
                        ]

                    else
                        []

                frameworkBlock =
                    if area == "Ethics & Society" && showTreeEmbedded then
                        [ viewFrameworkMap p isMobile argById ]

                    else if area == "Ethics & Society" && canEmbedFramework && not showTreeEmbedded then
                        [ row [ width fill ]
                            [ el [ alignRight ]
                                (Theme.subtleButton p
                                    { onPress = Just ToggleFrameworkTree
                                    , label = text "Show framework tree"
                                    }
                                )
                            ]
                        ]

                    else
                        []

                visibleCards =
                    areaArgs
                        |> List.filter
                            (\a ->
                                not (area == "Ethics & Society" && showTreeEmbedded && Set.member a.id frameworkIds)
                            )
                        |> List.map (viewArgCard p isMobile False)
            in
            column
                [ width fill
                , spacing 12
                , paddingEach { top = 4, right = 0, bottom = 10, left = 0 }
                ]
                (headerNode
                    ++ (if isCollapsed then
                            []

                        else
                            frameworkBlock ++ visibleCards
                       )
                )
    in
    List.map renderArea presentAreas


viewFrameworkMap : Palette -> Bool -> Dict.Dict String Argument -> Element Msg
viewFrameworkMap p isMobile argById =
    let
        maybeCore =
            Dict.get "name-the-trait" argById

        wildNodes =
            List.filterMap (\id -> Dict.get id argById) wildBranchIds

        sentienceNodes =
            List.filterMap (\id -> Dict.get id argById) sentienceBranchIds
    in
    case maybeCore of
        Nothing ->
            none

        Just coreArg ->
            column
                [ width fill
                , Background.color p.bgElevated
                , Border.width 1
                , Border.color p.border
                , Border.rounded Theme.radiusLg
                , padding
                    (if isMobile then
                        14

                     else
                        20
                    )
                , spacing 16
                , Element.htmlAttribute (Attr.id "framework-map")
                , Element.htmlAttribute (Attr.attribute "aria-label" "Ethical Consistency Framework")
                ]
                [ row [ width fill, spacing 12 ]
                    [ el
                        [ Theme.fontMono
                        , Font.size 11
                        , Font.semiBold
                        , Font.color p.accent
                        , Element.htmlAttribute (Attr.style "text-transform" "uppercase")
                        , Element.htmlAttribute (Attr.style "letter-spacing" "0.06em")
                        ]
                        (text "Ethical Consistency Framework")
                    , el [ alignRight ]
                        (Theme.subtleButton p
                            { onPress = Just ToggleFrameworkTree
                            , label = text "Show as list"
                            }
                        )
                    ]
                , column [ width fill, spacing 0 ]
                    [ Element.link
                        [ width (fill |> maximum 440)
                        , centerX
                        , Background.color p.bgSubtle
                        , Border.width 1
                        , Border.color p.accentBorder
                        , Border.rounded Theme.radius
                        , padding 14
                        , Theme.transitionAttr
                        , Element.mouseOver [ Background.color p.bgHover ]
                        ]
                        { url = "/arguments/" ++ coreArg.id
                        , label =
                            column [ width fill, spacing 6 ]
                                [ row [ width fill, spacing 8 ]
                                    [ el [ Theme.fontMono, Font.size 11, Font.color p.accent ]
                                        (text
                                            ("Core Baseline · "
                                                ++ String.fromInt (List.length coreArg.premises)
                                                ++ " premises · "
                                                ++ String.fromInt (List.length coreArg.definitions)
                                                ++ " defs"
                                            )
                                        )
                                    , el [ alignRight ] (confidenceDots p True coreArg.confidence)
                                    ]
                                , el [ Font.size 15, Font.semiBold, Font.color p.text ]
                                    (text coreArg.title)
                                ]
                        }
                    , el
                        [ width (px 1)
                        , height (px 18)
                        , centerX
                        , Background.color p.borderStrong
                        , Element.htmlAttribute (Attr.attribute "aria-hidden" "true")
                        ]
                        none
                    , Theme.grid2 isMobile
                        14
                        [ column
                            [ width fill
                            , height fill
                            , Background.color p.bg
                            , Border.width 1
                            , Border.color p.border
                            , Border.rounded Theme.radius
                            , padding 12
                            , spacing 8
                            ]
                            (el
                                [ Theme.fontMono
                                , Font.size 11
                                , Font.color p.textDim
                                , paddingEach { top = 0, right = 0, bottom = 4, left = 2 }
                                ]
                                (text "Wild Animals → Nature")
                                :: (wildNodes
                                        |> List.indexedMap
                                            (\idx a ->
                                                if idx > 0 then
                                                    [ el
                                                        [ centerX
                                                        , Font.size 12
                                                        , Font.color p.textDim
                                                        , Element.htmlAttribute (Attr.attribute "aria-hidden" "true")
                                                        ]
                                                        (text "↓")
                                                    , viewFrameworkNode p a
                                                    ]

                                                else
                                                    [ viewFrameworkNode p a ]
                                            )
                                        |> List.concat
                                   )
                            )
                        , column
                            [ width fill
                            , height fill
                            , Background.color p.bg
                            , Border.width 1
                            , Border.color p.border
                            , Border.rounded Theme.radius
                            , padding 12
                            , spacing 8
                            ]
                            (el
                                [ Theme.fontMono
                                , Font.size 11
                                , Font.color p.textDim
                                , paddingEach { top = 0, right = 0, bottom = 4, left = 2 }
                                ]
                                (text "Sentience Boundary")
                                :: List.map (viewFrameworkNode p) sentienceNodes
                            )
                        ]
                    ]
                ]


viewFrameworkNode : Palette -> Argument -> Element Msg
viewFrameworkNode p arg =
    Element.link
        [ width fill
        , Background.color p.bgElevated
        , Border.width 1
        , Border.color p.border
        , Border.rounded Theme.radiusSm
        , padding 12
        , Theme.transitionAttr
        , Theme.hoverStyle p
        ]
        { url = "/arguments/" ++ arg.id
        , label =
            column [ width fill, spacing 4 ]
                [ row [ width fill, spacing 8 ]
                    [ paragraph [ width fill, Font.size 14, Font.medium, Font.color p.text ]
                        [ text arg.title ]
                    , el [ alignRight, alignTop, paddingEach { top = 4, right = 0, bottom = 0, left = 0 } ]
                        (confidenceDots p True arg.confidence)
                    ]
                , el [ Theme.fontMono, Font.size 11, Font.color p.textDim ]
                    (text
                        (String.fromInt (List.length arg.premises)
                            ++ " premises · "
                            ++ String.fromInt (List.length arg.definitions)
                            ++ " defs"
                        )
                    )
                ]
        }


viewArgCard : Palette -> Bool -> Bool -> Argument -> Element Msg
viewArgCard p isMobile showArea arg =
    Element.link
        [ width fill
        , Background.color p.bgElevated
        , Border.width 1
        , Border.color p.border
        , Border.rounded Theme.radius
        , padding
            (if isMobile then
                14

             else
                18
            )
        , Theme.transitionAttr
        , Theme.hoverStyle p
        ]
        { url = "/arguments/" ++ arg.id
        , label =
            column [ width fill, spacing 9 ]
                [ row [ width fill, spacing 10 ]
                    ([ paragraph
                        [ Region.heading 2
                        , width fill
                        , Font.size 16
                        , Font.semiBold
                        , Font.color p.text
                        , Element.htmlAttribute (Attr.style "letter-spacing" "-0.015em")
                        ]
                        [ text arg.title ]
                     ]
                        ++ (if showArea then
                                [ el [ alignRight, alignTop, Theme.fontMono, Font.size 11, Font.color p.textDim ]
                                    (text arg.area)
                                ]

                            else
                                []
                           )
                    )
                , paragraph
                    [ Font.size 14
                    , Font.color p.textMuted
                    , Element.htmlAttribute (Attr.style "line-height" "1.55")
                    ]
                    [ text arg.summary ]
                , wrappedRow
                    [ width fill
                    , spacing 10
                    , paddingEach { top = 4, right = 0, bottom = 0, left = 0 }
                    ]
                    [ row
                        [ spacing 6
                        , Theme.fontMono
                        , Font.size 11
                        , Font.color p.textDim
                        ]
                        ([ text (String.fromInt (List.length arg.premises) ++ " premises") ]
                            ++ (if List.isEmpty arg.definitions then
                                    []

                                else
                                    [ text "·"
                                    , text (String.fromInt (List.length arg.definitions) ++ " defs")
                                    ]
                               )
                        )
                    , row
                        [ alignRight
                        , spacing 8
                        , centerY
                        , Element.htmlAttribute (Attr.title ("Confidence: " ++ String.fromInt arg.confidence ++ "/10 (" ++ confidenceLabel arg.confidence ++ ")"))
                        ]
                        [ el [ Theme.fontMono, Font.size 11, Font.color p.textDim ] (text "confidence:")
                        , confidenceDots p False arg.confidence
                        ]
                    ]
                ]
        }


detailView : Palette -> Bool -> SiteData -> String -> Element Msg
detailView p isMobile data slug =
    let
        argById =
            data.arguments
                |> List.map (\a -> ( a.id, a ))
                |> Dict.fromList
    in
    case Dict.get slug argById of
        Nothing ->
            Theme.notFoundView p
                { title = "Argument not found"
                , body = "That argument link does not exist."
                , backUrl = "/arguments"
                , backLabel = "← Back to Arguments"
                }

        Just entry ->
            let
                upstreamIds =
                    entry.buildsOn
                        ++ (data.arguments
                                |> List.filter (\o -> o.id /= entry.id && List.member entry.id o.entails)
                                |> List.map .id
                           )
                        |> Set.fromList
                        |> Set.toList

                downstreamIds =
                    entry.entails
                        ++ (data.arguments
                                |> List.filter (\o -> o.id /= entry.id && List.member entry.id o.buildsOn)
                                |> List.map .id
                           )
                        |> Set.fromList
                        |> Set.toList

                upstream =
                    List.filterMap (\id -> Dict.get id argById) upstreamIds

                downstream =
                    List.filterMap (\id -> Dict.get id argById) downstreamIds
            in
            column
                [ width (fill |> maximum Theme.readingWidth)
                , centerX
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
                [ row
                    [ spacing 8
                    , Theme.fontMono
                    , Font.size 12
                    , Font.color p.textDim
                    , Element.htmlAttribute (Attr.attribute "aria-label" "Breadcrumb")
                    ]
                    [ Element.link [ Element.mouseOver [ Font.color p.text ] ]
                        { url = "/arguments", label = text "Arguments" }
                    , text "/"
                    , Element.link [ Element.mouseOver [ Font.color p.text ] ]
                        { url = Route.argumentsUrl (Just entry.area), label = text entry.area }
                    ]
                , column [ width fill, spacing 12 ]
                    [ paragraph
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
                    , wrappedRow [ spacing 14, centerY ]
                        [ row [ spacing 6, Theme.fontMono, Font.size 12, Font.color p.textDim ]
                            ([ text (String.fromInt (List.length entry.premises) ++ " premises") ]
                                ++ (if List.isEmpty entry.definitions then
                                        []

                                    else
                                        [ text "·"
                                        , text (String.fromInt (List.length entry.definitions) ++ " definitions")
                                        ]
                                   )
                            )
                        , row
                            [ spacing 8
                            , centerY
                            , Element.htmlAttribute (Attr.title ("Confidence: " ++ String.fromInt entry.confidence ++ "/10 (" ++ confidenceLabel entry.confidence ++ ")"))
                            ]
                            [ el [ Theme.fontMono, Font.size 12, Font.color p.textDim ] (text "confidence:")
                            , confidenceDots p False entry.confidence
                            ]
                        ]
                    , paragraph
                        [ Font.size 15
                        , Font.color p.textMuted
                        , Element.htmlAttribute (Attr.style "line-height" "1.65")
                        ]
                        [ text entry.summary ]
                    ]
                , Theme.divider p
                , if List.isEmpty entry.definitions then
                    none

                  else
                    viewDefinitionsTable p isMobile entry.definitions
                , column
                    [ width fill
                    , spacing 16
                    , Element.htmlAttribute (Attr.attribute "aria-label" "Formal argument")
                    ]
                    (List.map (viewPremise p) entry.premises
                        ++ [ column
                                [ width fill
                                , Background.color p.bgElevated
                                , Border.width 1
                                , Border.color p.accentBorder
                                , Border.rounded Theme.radius
                                , padding 16
                                , spacing 8
                                ]
                                [ paragraph
                                    [ Font.size 15
                                    , Font.color p.text
                                    , Element.htmlAttribute (Attr.style "line-height" "1.65")
                                    ]
                                    [ el [ Theme.fontMono, Font.bold, Font.color p.accent ]
                                        (text (entry.conclusion.label ++ ") "))
                                    , text entry.conclusion.text
                                    ]
                                , if String.isEmpty entry.conclusion.formal then
                                    none

                                  else
                                    el
                                        [ Theme.fontMono
                                        , Font.size 13
                                        , Font.color p.accent
                                        , paddingEach { top = 0, right = 0, bottom = 0, left = 2 }
                                        ]
                                        (text (formatDisplayFormula True entry.conclusion.formal))
                                ]
                           ]
                    )
                , Theme.divider p
                , viewLogicalChain p isMobile upstream downstream
                , connectionsSection p isMobile entry.outgoing entry.incoming
                ]


viewDefinitionsTable : Palette -> Bool -> List Definition -> Element Msg
viewDefinitionsTable p isMobile defs =
    let
        symWidth =
            if isMobile then
                px 76

            else
                px 116
    in
    column
        [ width fill
        , Background.color p.bgElevated
        , Border.width 1
        , Border.color p.border
        , Border.rounded Theme.radius
        , Element.htmlAttribute (Attr.style "overflow" "hidden")
        , Element.htmlAttribute (Attr.attribute "aria-label" "Definitions")
        ]
        (row
            [ width fill
            , Background.color p.bgSubtle
            , Border.widthEach { top = 0, right = 0, bottom = 1, left = 0 }
            , Border.color p.border
            , paddingXY 14 9
            , spacing 14
            ]
            [ el
                [ width symWidth
                , Theme.fontMono
                , Font.size 11
                , Font.semiBold
                , Font.color p.textDim
                ]
                (text "Definiendum")
            , el
                [ width fill
                , Theme.fontMono
                , Font.size 11
                , Font.semiBold
                , Font.color p.textDim
                ]
                (text "Definiens")
            ]
            :: List.indexedMap
                (\idx def ->
                    row
                        [ width fill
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
                        , paddingXY 14 10
                        , spacing 14
                        ]
                        [ el
                            [ width symWidth
                            , alignTop
                            , Theme.fontMono
                            , Font.size 13
                            , Font.semiBold
                            , Font.color p.accent
                            ]
                            (text def.symbol)
                        , paragraph
                            [ width fill
                            , Font.size 14
                            , Font.color p.textSecondary
                            , Element.htmlAttribute (Attr.style "line-height" "1.55")
                            ]
                            [ text def.meaning ]
                        ]
                )
                defs
        )


viewPremise : Palette -> Premise -> Element Msg
viewPremise p pr =
    column
        [ width fill
        , paddingXY 4 2
        , spacing 6
        ]
        [ paragraph
            [ Font.size 15
            , Font.color p.textSecondary
            , Element.htmlAttribute (Attr.style "line-height" "1.65")
            ]
            [ el [ Theme.fontMono, Font.bold, Font.color p.text ]
                (text (pr.label ++ ") "))
            , text pr.text
            ]
        , if String.isEmpty pr.formal then
            none

          else
            el
                [ Theme.fontMono
                , Font.size 13
                , Font.color p.textDim
                , paddingEach { top = 0, right = 0, bottom = 0, left = 2 }
                ]
                (text (formatDisplayFormula False pr.formal))
        , if List.isEmpty pr.links then
            none

          else
            wrappedRow [ width fill, spacing 8, paddingEach { top = 2, right = 0, bottom = 0, left = 0 } ]
                (List.map (viewEvidenceLink p) pr.links)
        ]


viewEvidenceLink : Palette -> PremiseLink -> Element Msg
viewEvidenceLink p l =
    let
        attrs =
            [ paddingXY 9 4
            , Background.color p.bgElevated
            , Border.width 1
            , Border.color p.border
            , Border.rounded Theme.radiusSm
            , Font.size 12
            , Font.color p.accent
            , Theme.transitionAttr
            , Element.mouseOver
                [ Background.color p.accentSoft
                , Border.color p.accentBorder
                ]
            ]

        lbl =
            row [ spacing 5 ]
                [ el [ Element.htmlAttribute (Attr.attribute "aria-hidden" "true") ] (text "↗")
                , text l.title
                ]
    in
    if isExternalHref l.href then
        Element.newTabLink attrs { url = l.href, label = lbl }

    else
        Element.link attrs { url = l.href, label = lbl }


viewLogicalChain : Palette -> Bool -> List Argument -> List Argument -> Element Msg
viewLogicalChain p isMobile upstream downstream =
    if List.isEmpty upstream && List.isEmpty downstream then
        none

    else
        let
            cols =
                (if List.isEmpty upstream then
                    []

                 else
                    [ column [ width fill, spacing 8 ]
                        (el [ Theme.fontMono, Font.size 11, Font.color p.textDim ] (text "← Follows from")
                            :: List.map (viewChainNode p) upstream
                        )
                    ]
                )
                    ++ (if List.isEmpty downstream then
                            []

                        else
                            [ column [ width fill, spacing 8 ]
                                (el [ Theme.fontMono, Font.size 11, Font.color p.textDim ] (text "Leads to / supports →")
                                    :: List.map (viewChainNode p) downstream
                                )
                            ]
                       )

            singleCol =
                isMobile || List.length cols == 1
        in
        column
            [ width fill
            , Background.color p.bgElevated
            , Border.width 1
            , Border.color p.border
            , Border.rounded Theme.radius
            , padding 16
            , spacing 14
            , Element.htmlAttribute (Attr.attribute "aria-label" "Logical consistency chain")
            ]
            [ wrappedRow [ width fill, spacing 10 ]
                [ el
                    [ Theme.fontMono
                    , Font.size 11
                    , Font.semiBold
                    , Font.color p.accent
                    , Element.htmlAttribute (Attr.style "text-transform" "uppercase")
                    , Element.htmlAttribute (Attr.style "letter-spacing" "0.06em")
                    ]
                    (text "Logical Consistency Chain")
                , Element.link
                    [ alignRight
                    , Font.size 12
                    , Font.color p.textMuted
                    , Element.mouseOver [ Font.color p.accent ]
                    ]
                    { url = "/arguments?area=Ethics%20%26%20Society#framework-map"
                    , label = text "View full framework →"
                    }
                ]
            , Theme.grid2 singleCol 12 cols
            ]


viewChainNode : Palette -> Argument -> Element Msg
viewChainNode p arg =
    Element.link
        [ width fill
        , Background.color p.bg
        , Border.width 1
        , Border.color p.border
        , Border.rounded Theme.radiusSm
        , paddingXY 12 9
        , Theme.transitionAttr
        , Theme.hoverStyle p
        ]
        { url = "/arguments/" ++ arg.id
        , label =
            row [ width fill, spacing 10 ]
                [ paragraph [ width fill, Font.size 13, Font.medium, Font.color p.text ] [ text arg.title ]
                , el [ alignRight, centerY ] (confidenceDots p True arg.confidence)
                ]
        }

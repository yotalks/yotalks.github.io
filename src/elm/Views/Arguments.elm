module Views.Arguments exposing (detailView, indexView)

import Dict
import Helpers
    exposing
        ( areaIndex
        , areaOrder
        , clip
        , confidenceLabel
        , formatDisplayFormula
        , frameworkIds
        , isExternalHref
        , rawHtml
        , sentienceBranchIds
        , wildBranchIds
        )
import Html exposing (..)
import Html.Attributes as Attr
import Html.Events as Events
import Msg exposing (Msg(..))
import Route
import Set
import Types exposing (..)
import Views.Components exposing (confidenceDots, connectionsSection, searchIcon)


indexView : Model -> SiteData -> Maybe String -> Html Msg
indexView model data selectedArea =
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
                                    ++ List.map (\p -> p.text ++ " " ++ p.formal) arg.premises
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

        listContent =
            if List.isEmpty sorted then
                [ div [ Attr.class "empty-state" ] [ text "No arguments match that filter." ] ]

            else if model.argSort == SortByArea then
                renderGroupedByArea selectedArea showTreeEmbedded canEmbedFramework argById sorted

            else
                List.map viewArgCard sorted
    in
    div [ Attr.class "args-shell" ]
        [ header [ Attr.class "page-head" ]
            [ div [ Attr.class "page-eyebrow" ]
                [ text (String.fromInt (List.length data.arguments) ++ " formalized inferences") ]
            , h1 [] [ text site.argumentsTitle ]
            , p [] [ text site.argumentsSubtitle ]
            ]
        , div [ Attr.class "controls-bar" ]
            [ div [ Attr.class "search-box" ]
                [ searchIcon 15
                , input
                    [ Attr.type_ "text"
                    , Attr.placeholder "Search titles, summaries, or defined terms..."
                    , Attr.autocomplete False
                    , Attr.value model.argQuery
                    , Events.onInput SetArgQuery
                    ]
                    []
                , if String.isEmpty model.argQuery then
                    text ""

                  else
                    button
                        [ Attr.type_ "button"
                        , Attr.class "clear-btn"
                        , Attr.attribute "aria-label" "Clear filter"
                        , Events.onClick (SetArgQuery "")
                        ]
                        [ text "×" ]
                ]
            , label [ Attr.class "sort-wrap" ]
                [ span [] [ text "Sort by:" ]
                , select
                    [ Events.onInput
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
                    [ option [ Attr.value "area", Attr.selected (model.argSort == SortByArea) ] [ text "By Area" ]
                    , option [ Attr.value "confidence", Attr.selected (model.argSort == SortByConfidence) ] [ text "Confidence" ]
                    , option [ Attr.value "alpha", Attr.selected (model.argSort == SortByAlpha) ] [ text "Alphabetical" ]
                    , option [ Attr.value "premises", Attr.selected (model.argSort == SortByPremises) ] [ text "Premises" ]
                    ]
                ]
            ]
        , div [ Attr.class "area-pills", Attr.attribute "role" "tablist", Attr.attribute "aria-label" "Filter arguments by area" ]
            (button
                [ Attr.type_ "button"
                , Attr.class
                    (if selectedArea == Nothing then
                        "filter-pill active"

                     else
                        "filter-pill"
                    )
                , Events.onClick (SelectArgArea Nothing)
                ]
                [ text "All "
                , span [ Attr.class "pill-count" ] [ text (String.fromInt (List.length data.arguments)) ]
                ]
                :: List.map
                    (\area ->
                        let
                            cnt =
                                data.arguments |> List.filter (\a -> a.area == area) |> List.length
                        in
                        button
                            [ Attr.type_ "button"
                            , Attr.class
                                (if selectedArea == Just area then
                                    "filter-pill active"

                                 else
                                    "filter-pill"
                                )
                            , Events.onClick (SelectArgArea (Just area))
                            ]
                            [ text (area ++ " ")
                            , span [ Attr.class "pill-count" ] [ text (String.fromInt cnt) ]
                            ]
                    )
                    areas
            )
        , div [ Attr.class "args-list" ] listContent
        ]


renderGroupedByArea : Maybe String -> Bool -> Bool -> Dict.Dict String Argument -> List Argument -> List (Html Msg)
renderGroupedByArea selectedArea showTreeEmbedded canEmbedFramework argById sorted =
    let
        presentAreas =
            areaOrder
                |> List.filter (\area -> List.any (\a -> a.area == area) sorted)

        renderArea area =
            let
                areaArgs =
                    List.filter (\a -> a.area == area) sorted

                headerNode =
                    if selectedArea == Nothing then
                        [ div [ Attr.class "arg-area-divider" ]
                            [ text (area ++ " (" ++ String.fromInt (List.length areaArgs) ++ ")") ]
                        ]

                    else
                        []

                frameworkBlock =
                    if area == "Ethics & Society" && showTreeEmbedded then
                        [ viewFrameworkMap argById ]

                    else if area == "Ethics & Society" && canEmbedFramework && not showTreeEmbedded then
                        [ div [ Attr.class "fw-restore-bar" ]
                            [ span [] [ text "Showing all Ethics & Society arguments as a flat list." ]
                            , button
                                [ Attr.type_ "button"
                                , Attr.class "fw-toggle"
                                , Events.onClick ToggleFrameworkTree
                                ]
                                [ text "Show framework tree" ]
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
                        |> List.map viewArgCard
            in
            headerNode ++ frameworkBlock ++ visibleCards
    in
    List.concatMap renderArea presentAreas


viewFrameworkMap : Dict.Dict String Argument -> Html Msg
viewFrameworkMap argById =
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
            text ""

        Just coreArg ->
            section [ Attr.class "framework-map", Attr.id "framework-map", Attr.attribute "aria-label" "Ethical Consistency Framework" ]
                [ div [ Attr.class "fw-header" ]
                    [ div []
                        [ div [ Attr.class "fw-kicker" ] [ text "Ethical Consistency Framework" ]
                        , p [ Attr.class "fw-sub" ]
                            [ text "One sentience-based baseline connects animal rights, wild-animal intervention, abortion, and natalism." ]
                        ]
                    , button
                        [ Attr.type_ "button"
                        , Attr.class "fw-toggle"
                        , Events.onClick ToggleFrameworkTree
                        ]
                        [ text "Show as list" ]
                    ]
                , div [ Attr.class "fw-body" ]
                    [ a [ Attr.href ("/arguments/" ++ coreArg.id), Attr.class "fw-root" ]
                        [ div [ Attr.class "fw-node-top" ]
                            [ span [ Attr.class "fw-badge" ]
                                [ text
                                    ("Core Baseline · "
                                        ++ String.fromInt (List.length coreArg.premises)
                                        ++ " premises · "
                                        ++ String.fromInt (List.length coreArg.definitions)
                                        ++ " defs"
                                    )
                                ]
                            , confidenceDots True coreArg.confidence
                            ]
                        , strong [] [ text coreArg.title ]
                        , span [ Attr.class "fw-note" ]
                            [ text "Trait-adjusted human rights extend to all sentient beings (sentience—not species or cognitive \"personhood\")." ]
                        ]
                    , div [ Attr.class "fw-stem", Attr.attribute "aria-hidden" "true" ] []
                    , div [ Attr.class "fw-branches" ]
                        [ div [ Attr.class "fw-branch" ]
                            (div [ Attr.class "fw-branch-title" ] [ text "Wild Animals → Nature" ]
                                :: (wildNodes
                                        |> List.indexedMap
                                            (\idx a ->
                                                if idx > 0 then
                                                    [ div [ Attr.class "fw-arrow", Attr.attribute "aria-hidden" "true" ] [ text "↓" ]
                                                    , viewFrameworkNode a
                                                    ]

                                                else
                                                    [ viewFrameworkNode a ]
                                            )
                                        |> List.concat
                                   )
                            )
                        , div [ Attr.class "fw-branch" ]
                            (div [ Attr.class "fw-branch-title" ] [ text "Sentience Boundary" ]
                                :: List.map viewFrameworkNode sentienceNodes
                            )
                        ]
                    ]
                ]


viewFrameworkNode : Argument -> Html Msg
viewFrameworkNode arg =
    a [ Attr.href ("/arguments/" ++ arg.id), Attr.class "fw-node" ]
        [ div [ Attr.class "fw-node-top" ]
            [ span [ Attr.class "fw-node-title" ] [ text arg.title ]
            , confidenceDots True arg.confidence
            ]
        , span [ Attr.class "fw-node-hint" ] [ text (clip 118 arg.summary) ]
        , span [ Attr.class "fw-node-meta" ]
            [ text
                (String.fromInt (List.length arg.premises)
                    ++ " premises · "
                    ++ String.fromInt (List.length arg.definitions)
                    ++ " defs"
                )
            ]
        ]


viewArgCard : Argument -> Html Msg
viewArgCard arg =
    a [ Attr.href ("/arguments/" ++ arg.id), Attr.class "arg-card" ]
        [ div [ Attr.class "arg-card-head" ]
            [ h2 [] [ text arg.title ]
            , span [ Attr.class "pill" ] [ text arg.area ]
            ]
        , p [ Attr.class "arg-summary" ] [ text arg.summary ]
        , div [ Attr.class "arg-card-foot" ]
            [ div [ Attr.class "arg-card-meta" ]
                ([ span [] [ text (String.fromInt (List.length arg.premises) ++ " premises") ] ]
                    ++ (if List.isEmpty arg.definitions then
                            []

                        else
                            [ span [] [ text "·" ]
                            , span [] [ text (String.fromInt (List.length arg.definitions) ++ " defs") ]
                            ]
                       )
                )
            , span
                [ Attr.class "confidence-meter"
                , Attr.title ("Confidence: " ++ String.fromInt arg.confidence ++ "/10 (" ++ confidenceLabel arg.confidence ++ ")")
                ]
                [ span [ Attr.class "conf-word" ] [ text "confidence:" ]
                , confidenceDots False arg.confidence
                ]
            ]
        ]


detailView : SiteData -> String -> Html Msg
detailView data slug =
    let
        argById =
            data.arguments
                |> List.map (\a -> ( a.id, a ))
                |> Dict.fromList
    in
    case Dict.get slug argById of
        Nothing ->
            div [ Attr.class "not-found-shell" ]
                [ h1 [] [ text "Argument not found" ]
                , p [] [ text "That argument link does not exist." ]
                , a [ Attr.href "/arguments", Attr.class "btn-primary" ] [ text "← Back to Arguments" ]
                ]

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
            article [ Attr.class "arg-shell" ]
                [ div [ Attr.class "arg-nav" ]
                    [ a [ Attr.href "/arguments", Attr.class "back-link" ]
                        [ span [ Attr.class "back-circle", Attr.attribute "aria-hidden" "true" ] [ text "←" ]
                        , span [] [ text "Arguments" ]
                        ]
                    , a [ Attr.href (Route.argumentsUrl (Just entry.area)), Attr.class "pill" ]
                        [ text entry.area ]
                    ]
                , header [ Attr.class "arg-header" ]
                    [ h1 [] [ text entry.title ]
                    , div [ Attr.class "arg-meta-row" ]
                        ([ span [] [ text (String.fromInt (List.length entry.premises) ++ " premises") ] ]
                            ++ (if List.isEmpty entry.definitions then
                                    []

                                else
                                    [ span [ Attr.class "meta-dot" ] [ text "·" ]
                                    , span [] [ text (String.fromInt (List.length entry.definitions) ++ " definitions") ]
                                    ]
                               )
                        )
                    , div
                        [ Attr.class "confidence-row"
                        , Attr.title ("Confidence: " ++ String.fromInt entry.confidence ++ "/10 (" ++ confidenceLabel entry.confidence ++ ")")
                        ]
                        [ span [ Attr.class "confidence-label" ] [ text "confidence:" ]
                        , confidenceDots False entry.confidence
                        ]
                    , p [ Attr.class "arg-summary" ] [ text entry.summary ]
                    ]
                , hr [ Attr.class "arg-divider" ] []
                , if List.isEmpty entry.definitions then
                    text ""

                  else
                    section [ Attr.class "defs-section", Attr.attribute "aria-label" "Definitions" ]
                        [ div [ Attr.class "defs-table-wrap" ]
                            [ table [ Attr.class "defs-table" ]
                                [ thead []
                                    [ tr []
                                        [ th [ Attr.class "col-definiendum" ] [ text "Definiendum" ]
                                        , th [ Attr.class "col-definiens" ] [ text "Definiens" ]
                                        ]
                                    ]
                                , tbody []
                                    (List.map
                                        (\def ->
                                            tr []
                                                [ td [ Attr.class "def-symbol" ] [ text def.symbol ]
                                                , td [ Attr.class "def-meaning" ] [ text def.meaning ]
                                                ]
                                        )
                                        entry.definitions
                                    )
                                ]
                            ]
                        ]
                , section [ Attr.class "syllogism-section", Attr.attribute "aria-label" "Formal argument" ]
                    [ div [ Attr.class "syllogism-list" ]
                        (List.map viewPremise entry.premises
                            ++ [ div [ Attr.class "syllogism-step conclusion-step" ]
                                    [ p [ Attr.class "syllogism-text" ]
                                        [ strong [ Attr.class "syllogism-label conclusion-label" ]
                                            [ text (entry.conclusion.label ++ ")") ]
                                        , text (" " ++ entry.conclusion.text)
                                        ]
                                    , if String.isEmpty entry.conclusion.formal then
                                        text ""

                                      else
                                        div [ Attr.class "syllogism-formal conclusion-formal" ]
                                            [ text (formatDisplayFormula True entry.conclusion.formal) ]
                                    ]
                               ]
                        )
                    ]
                , hr [ Attr.class "arg-divider" ] []
                , viewLogicalChain upstream downstream
                , if String.isEmpty (String.trim entry.bodyHtml) then
                    text ""

                  else
                    section [ Attr.class "notes-section" ]
                        [ rawHtml "prose" entry.bodyHtml ]
                , connectionsSection entry.outgoing entry.incoming
                ]


viewPremise : Premise -> Html Msg
viewPremise p_ =
    div [ Attr.class "syllogism-step" ]
        [ p [ Attr.class "syllogism-text" ]
            [ strong [ Attr.class "syllogism-label" ] [ text (p_.label ++ ")") ]
            , text (" " ++ p_.text)
            ]
        , if String.isEmpty p_.formal then
            text ""

          else
            div [ Attr.class "syllogism-formal" ]
                [ text (formatDisplayFormula False p_.formal) ]
        , if List.isEmpty p_.links then
            text ""

          else
            div [ Attr.class "syllogism-links" ]
                (List.map
                    (\l ->
                        let
                            extAttrs =
                                if isExternalHref l.href then
                                    [ Attr.target "_blank", Attr.rel "noopener noreferrer" ]

                                else
                                    []
                        in
                        a ([ Attr.href l.href, Attr.class "evidence-link" ] ++ extAttrs)
                            [ span [ Attr.attribute "aria-hidden" "true" ] [ text "↗" ]
                            , span [] [ text l.title ]
                            ]
                    )
                    p_.links
                )
        ]


viewLogicalChain : List Argument -> List Argument -> Html Msg
viewLogicalChain upstream downstream =
    if List.isEmpty upstream && List.isEmpty downstream then
        text ""

    else
        let
            gridClass =
                if not (List.isEmpty upstream) && not (List.isEmpty downstream) then
                    "chain-grid"

                else
                    "chain-grid single-col"
        in
        section [ Attr.class "chain-section", Attr.attribute "aria-label" "Logical consistency chain" ]
            [ div [ Attr.class "chain-head" ]
                [ span [ Attr.class "chain-kicker" ] [ text "Logical Consistency Chain" ]
                , a [ Attr.href "/arguments?area=Ethics%20%26%20Society#framework-map", Attr.class "chain-map-link" ]
                    [ text "View full framework →" ]
                ]
            , div [ Attr.class gridClass ]
                [ if List.isEmpty upstream then
                    text ""

                  else
                    div [ Attr.class "chain-col" ]
                        [ div [ Attr.class "chain-dir" ] [ text "← Follows from" ]
                        , div [ Attr.class "chain-nodes" ] (List.map viewChainNode upstream)
                        ]
                , if List.isEmpty downstream then
                    text ""

                  else
                    div [ Attr.class "chain-col" ]
                        [ div [ Attr.class "chain-dir" ] [ text "Leads to / supports →" ]
                        , div [ Attr.class "chain-nodes" ] (List.map viewChainNode downstream)
                        ]
                ]
            ]


viewChainNode : Argument -> Html Msg
viewChainNode arg =
    a [ Attr.href ("/arguments/" ++ arg.id), Attr.class "chain-node" ]
        [ span [ Attr.class "chain-node-title" ] [ text arg.title ]
        , confidenceDots True arg.confidence
        ]

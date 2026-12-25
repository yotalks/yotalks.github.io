module Views.Articles exposing (detailView, indexView)

import Dict
import Helpers exposing (areaOrder, clip, rawHtml, uniqueStrings)
import Html exposing (..)
import Html.Attributes as Attr
import Html.Events as Events
import Json.Decode as D
import Msg exposing (Msg(..))
import Route
import Set
import Types exposing (..)
import Views.Components exposing (connectionsSection, searchIcon)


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


indexView : Model -> SiteData -> Maybe String -> Maybe String -> Html Msg
indexView model data selectedArea selectedSub =
    let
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
    in
    div [ Attr.class "library-layout" ]
        [ aside [ Attr.class "lib-sidebar", Attr.attribute "aria-label" "Article directory" ]
            [ div [ Attr.class "side-top" ]
                [ button
                    [ Attr.type_ "button"
                    , Attr.class
                        (if isOverview then
                            "tree-home active"

                         else
                            "tree-home"
                        )
                    , Events.onClick (SelectArticleFilter Nothing Nothing)
                    ]
                    [ span [] [ text "All Areas" ]
                    , span [ Attr.class "tree-count" ] [ text (String.fromInt (List.length items)) ]
                    ]
                ]
            , nav [ Attr.class "tree-nav" ]
                (List.map (viewSidebarGroup model selectedArea selectedSub) tree)
            ]
        , div [ Attr.class "lib-main" ]
            [ header [ Attr.class "lib-header" ]
                [ div []
                    [ div [ Attr.class "lib-breadcrumb" ] [ text breadcrumbText ]
                    , h1 [] [ text headingText ]
                    ]
                , select
                    [ Attr.class "mobile-jump"
                    , Attr.attribute "aria-label" "Jump to area or subtopic"
                    , Attr.value mobileVal
                    , Events.onInput MobileJumpChanged
                    ]
                    (option [ Attr.value "overview" ] [ text ("All Areas (" ++ String.fromInt (List.length items) ++ ")") ]
                        :: List.map
                            (\g ->
                                optgroup [ Attr.attribute "label" (g.area ++ " (" ++ String.fromInt g.count ++ ")") ]
                                    (option [ Attr.value ("area::" ++ g.area) ]
                                        [ text ("All " ++ g.area ++ " (" ++ String.fromInt g.count ++ ")") ]
                                        :: List.map
                                            (\sg ->
                                                option [ Attr.value ("sub::" ++ g.area ++ "::" ++ sg.name) ]
                                                    [ text ("— " ++ sg.name ++ " (" ++ String.fromInt sg.count ++ ")") ]
                                            )
                                            g.subgroups
                                    )
                            )
                            tree
                    )
                ]
            , div [ Attr.class "lib-controls" ]
                [ div [ Attr.class "search-box" ]
                    [ searchIcon 15
                    , input
                        [ Attr.type_ "text"
                        , Attr.placeholder ("Search all " ++ String.fromInt (List.length items) ++ " articles...")
                        , Attr.autocomplete False
                        , Attr.value model.articleQuery
                        , Events.onInput SetArticleQuery
                        ]
                        []
                    , if String.isEmpty model.articleQuery then
                        text ""

                      else
                        button
                            [ Attr.type_ "button"
                            , Attr.class "clear-btn"
                            , Attr.attribute "aria-label" "Clear search"
                            , Events.onClick (SetArticleQuery "")
                            ]
                            [ text "×" ]
                    ]
                , if isOverview then
                    text ""

                  else
                    div [ Attr.class "view-controls" ]
                        [ select
                            [ Attr.class "ctrl-select"
                            , Attr.attribute "aria-label" "Sort articles"
                            , Events.onInput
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
                            [ option [ Attr.value "az", Attr.selected (model.articleSort == ArticleAZ) ] [ text "A → Z" ]
                            , option [ Attr.value "za", Attr.selected (model.articleSort == ArticleZA) ] [ text "Z → A" ]
                            , option [ Attr.value "short", Attr.selected (model.articleSort == ArticleShort) ] [ text "Shortest first" ]
                            , option [ Attr.value "long", Attr.selected (model.articleSort == ArticleLong) ] [ text "Deepest first" ]
                            ]
                        , div [ Attr.class "view-toggle", Attr.attribute "role" "group", Attr.attribute "aria-label" "View density" ]
                            [ button
                                [ Attr.type_ "button"
                                , Attr.class
                                    (if model.articleView == ListView then
                                        "v-btn active"

                                     else
                                        "v-btn"
                                    )
                                , Events.onClick (SetArticleView ListView)
                                ]
                                [ text "List" ]
                            , button
                                [ Attr.type_ "button"
                                , Attr.class
                                    (if model.articleView == CardView then
                                        "v-btn active"

                                     else
                                        "v-btn"
                                    )
                                , Events.onClick (SetArticleView CardView)
                                ]
                                [ text "Cards" ]
                            ]
                        ]
                ]
            , if isOverview then
                div [ Attr.class "overview-grid" ] (List.map viewOverviewCard tree)

              else
                viewResults model items selectedArea selectedSub q
            ]
        ]


viewSidebarGroup : Model -> Maybe String -> Maybe String -> AreaTree -> Html Msg
viewSidebarGroup model selectedArea selectedSub g =
    let
        isAreaActive =
            selectedArea == Just g.area && selectedSub == Nothing

        isCollapsed =
            Set.member g.area model.collapsedAreas && selectedArea /= Just g.area
    in
    div [ Attr.class "tree-group" ]
        [ div [ Attr.class "tree-area-row" ]
            [ button
                [ Attr.type_ "button"
                , Attr.class
                    (if isAreaActive then
                        "tree-area-btn active"

                     else
                        "tree-area-btn"
                    )
                , Events.onClick (SelectArticleFilter (Just g.area) Nothing)
                ]
                [ span [] [ text g.area ]
                , span [ Attr.class "tree-count" ] [ text (String.fromInt g.count) ]
                ]
            , if List.isEmpty g.subgroups then
                text ""

              else
                button
                    [ Attr.type_ "button"
                    , Attr.class "tree-caret"
                    , Attr.attribute "aria-label" ("Toggle " ++ g.area ++ " subtopics")
                    , Events.onClick (ToggleSidebarArea g.area)
                    ]
                    [ text
                        (if isCollapsed then
                            "▸"

                         else
                            "▾"
                        )
                    ]
            ]
        , if List.isEmpty g.subgroups || isCollapsed then
            text ""

          else
            div [ Attr.class "tree-subs" ]
                (List.map
                    (\sg ->
                        let
                            isSubActive =
                                selectedArea == Just g.area && selectedSub == Just sg.name
                        in
                        button
                            [ Attr.type_ "button"
                            , Attr.class
                                (if isSubActive then
                                    "tree-sub-btn active"

                                 else
                                    "tree-sub-btn"
                                )
                            , Events.onClick (SelectArticleFilter (Just g.area) (Just sg.name))
                            ]
                            [ span [] [ text sg.name ]
                            , span [ Attr.class "tree-count" ] [ text (String.fromInt sg.count) ]
                            ]
                    )
                    g.subgroups
                )
        ]


viewOverviewCard : AreaTree -> Html Msg
viewOverviewCard g =
    section [ Attr.class "dir-card" ]
        [ button
            [ Attr.type_ "button"
            , Attr.class "dir-card-head"
            , Events.onClick (SelectArticleFilter (Just g.area) Nothing)
            ]
            [ h2 [] [ text g.area ]
            , span [ Attr.class "dir-count" ] [ text (String.fromInt g.count ++ " →") ]
            ]
        , if not (List.isEmpty g.subgroups) then
            div [ Attr.class "dir-sub-list" ]
                (List.map
                    (\sg ->
                        button
                            [ Attr.type_ "button"
                            , Attr.class "dir-sub-item"
                            , Events.onClick (SelectArticleFilter (Just g.area) (Just sg.name))
                            ]
                            [ span [] [ text sg.name ]
                            , span [ Attr.class "dir-sub-count" ] [ text (String.fromInt sg.count) ]
                            ]
                    )
                    g.subgroups
                )

          else
            let
                remaining =
                    g.count - List.length g.previewArticles
            in
            div [ Attr.class "dir-sub-list" ]
                (List.map
                    (\art ->
                        a [ Attr.href ("/articles/" ++ art.id), Attr.class "dir-sub-item" ]
                            [ span [] [ text art.title ]
                            , span [ Attr.class "dir-sub-count" ] [ text (String.fromInt art.mins ++ "m") ]
                            ]
                    )
                    g.previewArticles
                    ++ (if remaining > 0 then
                            [ button
                                [ Attr.type_ "button"
                                , Attr.class "dir-see-more"
                                , Events.onClick (SelectArticleFilter (Just g.area) Nothing)
                                ]
                                [ span [] [ text ("See " ++ String.fromInt remaining ++ " more") ]
                                , span [] [ text "→" ]
                                ]
                            ]

                        else
                            []
                       )
                )
        ]


viewResults : Model -> List ArticleMeta -> Maybe String -> Maybe String -> String -> Html Msg
viewResults model items selectedArea selectedSub q =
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
                                                    ([ i.title, i.area, i.subtopic, i.bottomLine ] ++ i.tags)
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
        div [ Attr.class "empty-state" ] [ text "No articles match your filter." ]

    else if selectedArea /= Nothing && selectedSub == Nothing && not hasQuery then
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
        in
        if List.isEmpty subNames then
            renderArticleCollection model.articleView hasQuery sorted

        else
            div []
                (List.map
                    (\sub ->
                        let
                            subItems =
                                List.filter (\i -> i.subtopic == sub) sorted
                        in
                        section [ Attr.class "sub-section" ]
                            [ div [ Attr.class "sub-section-head" ]
                                [ h2 [] [ text sub ]
                                , span [] [ text (String.fromInt (List.length subItems)) ]
                                ]
                            , renderArticleCollection model.articleView hasQuery subItems
                            ]
                    )
                    subNames
                )

    else
        renderArticleCollection model.articleView hasQuery sorted


renderArticleCollection : ArticleViewMode -> Bool -> List ArticleMeta -> Html Msg
renderArticleCollection mode showBadge list =
    case mode of
        CardView ->
            div [ Attr.class "r-grid" ] (List.map viewArticleCard list)

        ListView ->
            div [ Attr.class "r-list" ] (List.map (viewArticleRow showBadge) list)


viewArticleRow : Bool -> ArticleMeta -> Html Msg
viewArticleRow showBadge item =
    a [ Attr.href ("/articles/" ++ item.id), Attr.class "r-row" ]
        [ div [ Attr.class "r-row-main" ]
            [ span [ Attr.class "r-row-title" ] [ text item.title ]
            , span [ Attr.class "r-row-excerpt" ] [ text (clip 145 item.bottomLine) ]
            ]
        , div [ Attr.class "r-row-meta" ]
            ((if showBadge then
                [ span [ Attr.class "r-row-area" ]
                    [ text
                        (if String.isEmpty item.subtopic then
                            item.area

                         else
                            item.subtopic
                        )
                    ]
                ]

              else
                []
             )
                ++ [ span [ Attr.class "r-mins" ] [ text (String.fromInt item.mins ++ "m") ] ]
            )
        ]


viewArticleCard : ArticleMeta -> Html Msg
viewArticleCard item =
    a [ Attr.href ("/articles/" ++ item.id), Attr.class "r-card" ]
        [ div [ Attr.class "r-card-top" ]
            [ h3 [] [ text item.title ]
            , span [ Attr.class "r-mins" ] [ text (String.fromInt item.mins ++ "m") ]
            ]
        , p [] [ text (clip 145 item.bottomLine) ]
        , if String.isEmpty item.subtopic then
            text ""

          else
            span [ Attr.class "r-sub-tag" ] [ text item.subtopic ]
        ]


detailView : Model -> SiteData -> String -> Html Msg
detailView model data slug =
    let
        maybeMeta =
            data.articles
                |> List.filter (\a -> a.id == slug)
                |> List.head
    in
    case maybeMeta of
        Nothing ->
            div [ Attr.class "not-found-shell" ]
                [ h1 [] [ text "Article not found" ]
                , p [] [ text "That article link does not exist." ]
                , a [ Attr.href "/articles", Attr.class "btn-primary" ] [ text "← Back to Articles" ]
                ]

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
            article [ Attr.class "reading-shell", Attr.id "top" ]
                [ div [ Attr.class "meta-bar" ]
                    [ nav [ Attr.class "breadcrumb", Attr.attribute "aria-label" "Breadcrumb" ]
                        ([ a [ Attr.href "/articles" ] [ text "Articles" ]
                         , span [] [ text "/" ]
                         , a [ Attr.href (Route.articlesUrl (Just entry.area) Nothing) ] [ text entry.area ]
                         ]
                            ++ (if String.isEmpty entry.subtopic then
                                    []

                                else
                                    [ span [] [ text "/" ]
                                    , a [ Attr.href (Route.articlesUrl (Just entry.area) (Just entry.subtopic)) ]
                                        [ text entry.subtopic ]
                                    ]
                               )
                        )
                    , span [ Attr.class "read-time" ] [ text (String.fromInt entry.mins ++ " min read") ]
                    ]
                , header [ Attr.class "article-header" ]
                    [ h1 [] [ text entry.title ]
                    , if List.isEmpty entry.tags then
                        text ""

                      else
                        div [ Attr.class "article-tags" ]
                            (List.map (\t -> span [ Attr.class "pill" ] [ text ("#" ++ t) ]) entry.tags)
                    ]
                , if String.isEmpty entry.bottomLine then
                    text ""

                  else
                    div [ Attr.class "bottom-line" ]
                        [ div [ Attr.class "bottom-line-label" ] [ text "Bottom line" ]
                        , p [] [ text entry.bottomLine ]
                        ]
                , case bodyState of
                    Loading ->
                        div [ Attr.class "loading-shell" ] [ text "Loading article…" ]

                    Failure err ->
                        div [ Attr.class "empty-state" ] [ text ("Could not load article: " ++ err) ]

                    Success body ->
                        let
                            tocHeadings =
                                List.filter (\h -> h.depth == 2) body.headings
                        in
                        div []
                            [ if List.length tocHeadings >= 3 then
                                node "details"
                                    [ Attr.class "toc-box" ]
                                    [ node "summary"
                                        []
                                        [ text ("On this page (" ++ String.fromInt (List.length tocHeadings) ++ " sections)") ]
                                    , ol [ Attr.class "toc-list" ]
                                        (List.map
                                            (\h ->
                                                li []
                                                    [ a
                                                        [ Attr.href ("#" ++ h.slug)
                                                        , Events.preventDefaultOn "click" (D.succeed ( ScrollToSection h.slug, True ))
                                                        ]
                                                        [ text h.text ]
                                                    ]
                                            )
                                            tocHeadings
                                        )
                                    ]

                              else
                                text ""
                            , rawHtml "prose" body.bodyHtml
                            ]
                , connectionsSection entry.outgoing entry.incoming
                , viewSiblingNav entry.subtopic prevSib nextSib
                , if entry.mins >= 3 then
                    div [ Attr.class "back-top" ]
                        [ a
                            [ Attr.href "#top"
                            , Events.preventDefaultOn "click" (D.succeed ( ScrollToSection "", True ))
                            ]
                            [ text "↑ Back to top" ]
                        ]

                  else
                    text ""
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


viewSiblingNav : String -> Maybe ArticleMeta -> Maybe ArticleMeta -> Html Msg
viewSiblingNav sub prevSib nextSib =
    if prevSib == Nothing && nextSib == Nothing then
        text ""

    else
        nav [ Attr.class "sibling-nav", Attr.attribute "aria-label" ("More in " ++ sub) ]
            [ case prevSib of
                Just p_ ->
                    a [ Attr.href ("/articles/" ++ p_.id), Attr.class "sib-link prev" ]
                        [ span [ Attr.class "sib-dir" ] [ text ("← Previous in " ++ sub) ]
                        , span [ Attr.class "sib-title" ] [ text p_.title ]
                        ]

                Nothing ->
                    div [] []
            , case nextSib of
                Just n_ ->
                    a [ Attr.href ("/articles/" ++ n_.id), Attr.class "sib-link next" ]
                        [ span [ Attr.class "sib-dir" ] [ text ("Next in " ++ sub ++ " →") ]
                        , span [ Attr.class "sib-title" ] [ text n_.title ]
                        ]

                Nothing ->
                    div [] []
            ]

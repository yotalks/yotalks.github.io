module Views.Home exposing (view)

import Helpers exposing (areaOrder, uniqueStrings)
import Html exposing (..)
import Html.Attributes as Attr
import Msg exposing (Msg)
import Route
import Types exposing (..)
import Views.Components exposing (confidenceDots)


view : SiteData -> Html Msg
view data =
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
                            Just (viewAreaCard area areaArts)
                    )
    in
    div []
        [ section [ Attr.class "hero" ]
            [ div [ Attr.class "hero-eyebrow" ]
                [ span [] [ text (String.fromInt (List.length data.arguments) ++ " arguments") ]
                , span [ Attr.class "sep" ] [ text "·" ]
                , span [] [ text (String.fromInt (List.length data.articles) ++ " articles") ]
                ]
            , h1 [] [ text site.heroTitle ]
            , p [ Attr.class "hero-sub" ] [ text site.heroSubtitle ]
            , div [ Attr.class "hero-actions" ]
                [ a [ Attr.href "/arguments", Attr.class "btn-primary" ] [ text site.heroPrimaryCta ]
                , a [ Attr.href "/articles", Attr.class "btn-secondary" ] [ text site.heroSecondaryCta ]
                ]
            ]
        , section [ Attr.class "section" ]
            [ div [ Attr.class "section-head" ]
                [ h2 [] [ text "Library by Area" ]
                , a [ Attr.href "/articles", Attr.class "section-link" ] [ text "Full directory →" ]
                ]
            , div [ Attr.class "areas-grid" ] areaCards
            ]
        , section [ Attr.class "section" ]
            [ div [ Attr.class "section-head" ]
                [ h2 [] [ text "Core Arguments" ]
                , a [ Attr.href "/arguments", Attr.class "section-link" ]
                    [ text ("All " ++ String.fromInt (List.length data.arguments) ++ " arguments →") ]
                ]
            , div [ Attr.class "arg-grid" ] (List.map viewArgPreview sortedArgs)
            ]
        ]


viewAreaCard : String -> List ArticleMeta -> Html Msg
viewAreaCard area areaArts =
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

        subChips =
            if not (List.isEmpty subNames) then
                List.map
                    (\sub ->
                        let
                            cnt =
                                areaArts |> List.filter (\t -> t.subtopic == sub) |> List.length
                        in
                        a [ Attr.href (Route.articlesUrl (Just area) (Just sub)), Attr.class "area-sub-chip" ]
                            [ text (sub ++ " ")
                            , span [] [ text (String.fromInt cnt) ]
                            ]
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
                        a [ Attr.href ("/articles/" ++ art.id), Attr.class "area-sub-chip" ]
                            [ text art.title ]
                    )
                    preview
                    ++ (if remaining > 0 then
                            [ a [ Attr.href (Route.articlesUrl (Just area) Nothing), Attr.class "area-sub-chip area-more-chip" ]
                                [ text ("See " ++ String.fromInt remaining ++ " more →") ]
                            ]

                        else
                            []
                       )
    in
    div [ Attr.class "area-card" ]
        [ a [ Attr.href (Route.articlesUrl (Just area) Nothing), Attr.class "area-head-link" ]
            [ span [ Attr.class "area-name" ] [ text area ]
            , span [ Attr.class "area-meta" ] [ text (String.fromInt (List.length areaArts) ++ " articles") ]
            ]
        , div [ Attr.class "area-subs" ] subChips
        ]


viewArgPreview : Argument -> Html Msg
viewArgPreview arg =
    a [ Attr.href ("/arguments/" ++ arg.id), Attr.class "arg-preview" ]
        [ div [ Attr.class "arg-preview-top" ]
            [ span [ Attr.class "area-label" ] [ text arg.area ]
            , span [ Attr.class "confidence-meter" ] [ confidenceDots False arg.confidence ]
            ]
        , h3 [] [ text arg.title ]
        , p [] [ text arg.summary ]
        , div [ Attr.class "arg-preview-foot" ]
            ([ span [] [ text (String.fromInt (List.length arg.premises) ++ " premises") ] ]
                ++ (if List.isEmpty arg.definitions then
                        []

                    else
                        [ span [] [ text "·" ]
                        , span [] [ text (String.fromInt (List.length arg.definitions) ++ " definitions") ]
                        ]
                   )
            )
        ]

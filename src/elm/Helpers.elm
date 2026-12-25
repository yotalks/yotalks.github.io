module Helpers exposing
    ( areaIndex
    , areaOrder
    , clip
    , confidenceLabel
    , formatDisplayFormula
    , frameworkIds
    , isExternalHref
    , rawHtml
    , sentienceBranchIds
    , uniqueStrings
    , wildBranchIds
    )

import Html exposing (Html)
import Html.Attributes as Attr
import Json.Encode as Encode
import Set exposing (Set)


areaOrder : List String
areaOrder =
    [ "Exercise Science"
    , "Nutrition & Health"
    , "Ethics & Society"
    , "Philosophy & Science"
    , "Research Methods"
    ]


areaIndex : String -> Int
areaIndex area =
    areaOrder
        |> List.indexedMap Tuple.pair
        |> List.filter (\( _, a ) -> a == area)
        |> List.head
        |> Maybe.map Tuple.first
        |> Maybe.withDefault 99


frameworkIds : Set String
frameworkIds =
    Set.fromList
        [ "name-the-trait"
        , "anti-predation-and-culling-predators"
        , "anti-rewilding-and-displacing-nature"
        , "pro-displacing-nature"
        , "anti-anti-natalism"
        , "abortion-sentience-framework"
        , "vegan-bivalves"
        ]


wildBranchIds : List String
wildBranchIds =
    [ "anti-predation-and-culling-predators"
    , "anti-rewilding-and-displacing-nature"
    , "pro-displacing-nature"
    , "anti-anti-natalism"
    ]


sentienceBranchIds : List String
sentienceBranchIds =
    [ "abortion-sentience-framework"
    , "vegan-bivalves"
    ]


confidenceLabel : Int -> String
confidenceLabel n =
    if n >= 10 then
        "Near-certain"

    else if n >= 9 then
        "Very high"

    else if n >= 8 then
        "High"

    else if n >= 6 then
        "Moderate"

    else
        "Tentative"


formatDisplayFormula : Bool -> String -> String
formatDisplayFormula isConclusion raw =
    let
        trimmed =
            String.trim raw

        unwrapped =
            if String.startsWith "(" trimmed && String.endsWith ")" trimmed then
                String.slice 1 -1 trimmed

            else
                trimmed
    in
    if isConclusion then
        let
            body =
                unwrapped
                    |> stripLeadingSymbol "∴"
                    |> stripLeadingSymbol "⊢"
                    |> stripLeadingSymbol "⊨"
                    |> String.trim
        in
        "(∴ " ++ body ++ ")"

    else
        "(" ++ unwrapped ++ ")"


stripLeadingSymbol : String -> String -> String
stripLeadingSymbol sym s =
    if String.startsWith sym s then
        String.dropLeft (String.length sym) s

    else
        s


clip : Int -> String -> String
clip maxLen text =
    let
        clean =
            text
                |> String.words
                |> String.join " "
    in
    if String.length clean <= maxLen then
        clean

    else
        let
            sliced =
                String.left maxLen clean

            words =
                String.split " " sliced
        in
        case List.reverse words of
            _ :: rest ->
                (rest |> List.reverse |> String.join " ") ++ "…"

            [] ->
                sliced ++ "…"


uniqueStrings : List String -> List String
uniqueStrings list =
    List.foldr
        (\item acc ->
            if List.member item acc then
                acc

            else
                item :: acc
        )
        []
        list


isExternalHref : String -> Bool
isExternalHref href =
    String.startsWith "http://" href || String.startsWith "https://" href


rawHtml : String -> String -> Html msg
rawHtml className htmlStr =
    Html.node "yo-prose"
        [ Attr.class className
        , Attr.property "content" (Encode.string htmlStr)
        ]
        []

module Route exposing (articlesUrl, argumentsUrl, parseUrl)

import Types exposing (Route(..))
import Url exposing (Url)
import Url.Parser as Parser exposing ((</>), (<?>), Parser)
import Url.Parser.Query as Query


parseUrl : Url -> Route
parseUrl rawUrl =
    let
        normalizedPath =
            if rawUrl.path /= "/" && String.endsWith "/" rawUrl.path then
                String.dropRight 1 rawUrl.path

            else
                rawUrl.path

        cleanUrl =
            { rawUrl | path = normalizedPath }
    in
    Parser.parse routeParser cleanUrl
        |> Maybe.withDefault NotFound


routeParser : Parser (Route -> a) a
routeParser =
    Parser.oneOf
        [ Parser.map Home Parser.top
        , Parser.map Arguments (Parser.s "arguments" <?> Query.string "area")
        , Parser.map ArgumentDetail (Parser.s "arguments" </> Parser.string)
        , Parser.map Articles (Parser.s "articles" <?> Query.string "area" <?> Query.string "subtopic")
        , Parser.map ArticleDetail (Parser.s "articles" </> Parser.string)
        ]


argumentsUrl : Maybe String -> String
argumentsUrl maybeArea =
    case maybeArea of
        Just area ->
            "/arguments?area=" ++ Url.percentEncode area

        Nothing ->
            "/arguments"


articlesUrl : Maybe String -> Maybe String -> String
articlesUrl maybeArea maybeSub =
    case ( maybeArea, maybeSub ) of
        ( Just area, Just sub ) ->
            "/articles?area=" ++ Url.percentEncode area ++ "&subtopic=" ++ Url.percentEncode sub

        ( Just area, Nothing ) ->
            "/articles?area=" ++ Url.percentEncode area

        _ ->
            "/articles"

module Decoders exposing (articleBodyDecoder, siteDataDecoder)

import Json.Decode as D exposing (Decoder)
import Types exposing (..)


optionalString : String -> Decoder String
optionalString fieldName =
    D.oneOf
        [ D.field fieldName D.string
        , D.succeed ""
        ]


optionalList : String -> Decoder a -> Decoder (List a)
optionalList fieldName itemDecoder =
    D.oneOf
        [ D.field fieldName (D.list itemDecoder)
        , D.succeed []
        ]


socialsDecoder : Decoder Socials
socialsDecoder =
    D.map5 Socials
        (optionalString "youtube")
        (optionalString "x")
        (optionalString "instagram")
        (optionalString "tiktok")
        (optionalString "discord")


siteConfigDecoder : Decoder SiteConfig
siteConfigDecoder =
    D.map8
        (\siteName metaDescription heroTitle heroSubtitle heroPrimaryCta heroSecondaryCta argumentsTitle argumentsSubtitle ->
            \articlesTitle articlesSubtitle footerText socials ->
                { siteName = siteName
                , metaDescription = metaDescription
                , heroTitle = heroTitle
                , heroSubtitle = heroSubtitle
                , heroPrimaryCta = heroPrimaryCta
                , heroSecondaryCta = heroSecondaryCta
                , argumentsTitle = argumentsTitle
                , argumentsSubtitle = argumentsSubtitle
                , articlesTitle = articlesTitle
                , articlesSubtitle = articlesSubtitle
                , footerText = footerText
                , socials = socials
                }
        )
        (optionalString "siteName")
        (optionalString "metaDescription")
        (optionalString "heroTitle")
        (optionalString "heroSubtitle")
        (optionalString "heroPrimaryCta")
        (optionalString "heroSecondaryCta")
        (optionalString "argumentsTitle")
        (optionalString "argumentsSubtitle")
        |> andMap (optionalString "articlesTitle")
        |> andMap (optionalString "articlesSubtitle")
        |> andMap (optionalString "footerText")
        |> andMap (D.field "socials" socialsDecoder)


andMap : Decoder a -> Decoder (a -> b) -> Decoder b
andMap =
    D.map2 (|>)


definitionDecoder : Decoder Definition
definitionDecoder =
    D.map2 Definition
        (D.field "symbol" D.string)
        (D.field "meaning" D.string)


premiseLinkDecoder : Decoder PremiseLink
premiseLinkDecoder =
    D.map2 PremiseLink
        (D.field "title" D.string)
        (D.field "href" D.string)


premiseDecoder : Decoder Premise
premiseDecoder =
    D.map4 Premise
        (D.field "label" D.string)
        (D.field "text" D.string)
        (optionalString "formal")
        (optionalList "links" premiseLinkDecoder)


conclusionDecoder : Decoder Conclusion
conclusionDecoder =
    D.map3 Conclusion
        (optionalString "label")
        (D.field "text" D.string)
        (optionalString "formal")


graphLinkDecoder : Decoder GraphLink
graphLinkDecoder =
    D.map3 GraphLink
        (D.field "title" D.string)
        (D.field "type" D.string)
        (D.field "href" D.string)


argumentDecoder : Decoder Argument
argumentDecoder =
    D.succeed Argument
        |> andMap (D.field "id" D.string)
        |> andMap (D.field "title" D.string)
        |> andMap (D.field "area" D.string)
        |> andMap (D.field "summary" D.string)
        |> andMap (D.field "confidence" D.int)
        |> andMap (optionalList "definitions" definitionDecoder)
        |> andMap (optionalList "premises" premiseDecoder)
        |> andMap (D.field "conclusion" conclusionDecoder)
        |> andMap (optionalList "buildsOn" D.string)
        |> andMap (optionalList "entails" D.string)
        |> andMap (optionalString "bodyHtml")
        |> andMap (optionalList "outgoing" graphLinkDecoder)
        |> andMap (optionalList "incoming" graphLinkDecoder)


articleMetaDecoder : Decoder ArticleMeta
articleMetaDecoder =
    D.succeed ArticleMeta
        |> andMap (D.field "id" D.string)
        |> andMap (D.field "title" D.string)
        |> andMap (D.field "area" D.string)
        |> andMap (optionalString "subtopic")
        |> andMap (optionalString "section")
        |> andMap (optionalString "bottomLine")
        |> andMap (optionalList "tags" D.string)
        |> andMap (D.field "mins" D.int)
        |> andMap (optionalList "outgoing" graphLinkDecoder)
        |> andMap (optionalList "incoming" graphLinkDecoder)


siteDataDecoder : Decoder SiteData
siteDataDecoder =
    D.map3 SiteData
        (D.field "site" siteConfigDecoder)
        (D.field "arguments" (D.list argumentDecoder))
        (D.field "articles" (D.list articleMetaDecoder))


headingDecoder : Decoder Heading
headingDecoder =
    D.map3 Heading
        (D.field "depth" D.int)
        (D.field "slug" D.string)
        (D.field "text" D.string)


articleBodyDecoder : Decoder ArticleBody
articleBodyDecoder =
    D.map3 ArticleBody
        (D.field "id" D.string)
        (D.field "bodyHtml" D.string)
        (optionalList "headings" headingDecoder)

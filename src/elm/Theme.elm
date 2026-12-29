module Theme exposing
    ( Palette
    , argsWidth
    , divider
    , emptyState
    , fontMono
    , fontSans
    , grid2
    , headerHeight
    , hoverStyle
    , kbdBadge
    , maxWidth
    , notFoundView
    , palette
    , pillButton
    , primaryLink
    , radius
    , radiusLg
    , radiusSm
    , readingWidth
    , secondaryLink
    , skeletonBlock
    , subtleButton
    , textInputStyle
    , transitionAttr
    )

import Element exposing (Attribute, Color, Element, alignTop, centerX, column, el, fill, height, maximum, none, padding, paddingXY, px, rgb255, rgba255, row, spacing, text, width)
import Element.Background as Background
import Element.Border as Border
import Element.Font as Font
import Element.Input as Input
import Html.Attributes as Attr
import Types exposing (Theme(..))


type alias Palette =
    { bg : Color
    , bgElevated : Color
    , bgSubtle : Color
    , bgHover : Color
    , border : Color
    , borderStrong : Color
    , text : Color
    , textSecondary : Color
    , textMuted : Color
    , textDim : Color
    , accent : Color
    , accentDim : Color
    , accentSoft : Color
    , accentBorder : Color
    , accentTextOn : Color
    , headerBg : Color
    , backdrop : Color
    }


palette : Theme -> Palette
palette theme =
    case theme of
        Dark ->
            { bg = rgb255 9 9 11
            , bgElevated = rgb255 17 17 20
            , bgSubtle = rgb255 23 23 28
            , bgHover = rgb255 28 28 34
            , border = rgb255 35 35 41
            , borderStrong = rgb255 52 52 62
            , text = rgb255 244 244 245
            , textSecondary = rgb255 212 212 216
            , textMuted = rgb255 161 161 170
            , textDim = rgb255 113 113 122
            , accent = rgb255 52 211 153
            , accentDim = rgb255 16 185 129
            , accentSoft = rgba255 52 211 153 0.09
            , accentBorder = rgba255 52 211 153 0.34
            , accentTextOn = rgb255 9 9 11
            , headerBg = rgba255 9 9 11 0.84
            , backdrop = rgba255 0 0 0 0.7
            }

        Light ->
            { bg = rgb255 250 250 250
            , bgElevated = rgb255 255 255 255
            , bgSubtle = rgb255 244 244 245
            , bgHover = rgb255 236 236 239
            , border = rgb255 228 228 231
            , borderStrong = rgb255 212 212 216
            , text = rgb255 9 9 11
            , textSecondary = rgb255 39 39 42
            , textMuted = rgb255 82 82 91
            , textDim = rgb255 113 113 122
            , accent = rgb255 5 150 105
            , accentDim = rgb255 4 120 87
            , accentSoft = rgba255 5 150 105 0.08
            , accentBorder = rgba255 5 150 105 0.3
            , accentTextOn = rgb255 255 255 255
            , headerBg = rgba255 250 250 250 0.86
            , backdrop = rgba255 9 9 11 0.45
            }


maxWidth : Int
maxWidth =
    1080


readingWidth : Int
readingWidth =
    720


argsWidth : Int
argsWidth =
    820


headerHeight : Int
headerHeight =
    58


radiusSm : Int
radiusSm =
    6


radius : Int
radius =
    10


radiusLg : Int
radiusLg =
    14


fontSans : Attribute msg
fontSans =
    Font.family
        [ Font.typeface "Inter"
        , Font.typeface "-apple-system"
        , Font.typeface "BlinkMacSystemFont"
        , Font.typeface "Segoe UI"
        , Font.typeface "Roboto"
        , Font.sansSerif
        ]


fontMono : Attribute msg
fontMono =
    Font.family
        [ Font.typeface "JetBrains Mono"
        , Font.typeface "ui-monospace"
        , Font.typeface "SFMono-Regular"
        , Font.typeface "Menlo"
        , Font.monospace
        ]


transitionAttr : Attribute msg
transitionAttr =
    Element.htmlAttribute (Attr.style "transition" "background-color 140ms ease, border-color 140ms ease, color 140ms ease")


hoverStyle : Palette -> Attribute msg
hoverStyle p =
    Element.mouseOver
        [ Background.color p.bgHover
        , Border.color p.borderStrong
        ]


divider : Palette -> Element msg
divider p =
    el
        [ width fill
        , height (px 1)
        , Background.color p.border
        ]
        none


kbdBadge : Palette -> String -> Element msg
kbdBadge p label =
    el
        [ fontMono
        , Font.size 11
        , Font.color p.textDim
        , Background.color p.bgSubtle
        , Border.width 1
        , Border.color p.border
        , Border.rounded 4
        , paddingXY 5 2
        ]
        (text label)


primaryLink : Palette -> { url : String, label : String } -> Element msg
primaryLink p cfg =
    Element.link
        [ Background.color p.accent
        , Font.color p.accentTextOn
        , Font.size 14
        , Font.semiBold
        , paddingXY 18 10
        , Border.rounded radiusSm
        , transitionAttr
        , Element.mouseOver [ Background.color p.accentDim ]
        ]
        { url = cfg.url
        , label = text cfg.label
        }


secondaryLink : Palette -> { url : String, label : String } -> Element msg
secondaryLink p cfg =
    Element.link
        [ Background.color p.bgElevated
        , Font.color p.text
        , Font.size 14
        , Font.medium
        , paddingXY 18 10
        , Border.width 1
        , Border.color p.border
        , Border.rounded radiusSm
        , transitionAttr
        , hoverStyle p
        ]
        { url = cfg.url
        , label = text cfg.label
        }


subtleButton : Palette -> { onPress : Maybe msg, label : Element msg } -> Element msg
subtleButton p cfg =
    Input.button
        [ Background.color p.bgElevated
        , Font.color p.textMuted
        , Font.size 12
        , Font.medium
        , paddingXY 10 6
        , Border.width 1
        , Border.color p.border
        , Border.rounded radiusSm
        , transitionAttr
        , Element.mouseOver
            [ Background.color p.bgHover
            , Border.color p.borderStrong
            , Font.color p.text
            ]
        ]
        cfg


pillButton : Palette -> Bool -> { onPress : Maybe msg, label : Element msg } -> Element msg
pillButton p isActive cfg =
    Input.button
        [ Background.color
            (if isActive then
                p.accentSoft

             else
                p.bgElevated
            )
        , Font.color
            (if isActive then
                p.accent

             else
                p.textMuted
            )
        , Font.size 13
        , Font.medium
        , paddingXY 12 6
        , Border.width 1
        , Border.color
            (if isActive then
                p.accentBorder

             else
                p.border
            )
        , Border.rounded 999
        , transitionAttr
        , Element.mouseOver
            [ Background.color
                (if isActive then
                    p.accentSoft

                 else
                    p.bgHover
                )
            , Border.color
                (if isActive then
                    p.accentBorder

                 else
                    p.borderStrong
                )
            , Font.color
                (if isActive then
                    p.accent

                 else
                    p.text
                )
            ]
        ]
        cfg


textInputStyle : Palette -> List (Attribute msg)
textInputStyle p =
    [ width fill
    , height (px 40)
    , Element.htmlAttribute (Attr.style "min-width" "0")
    , Background.color p.bgElevated
    , Font.color p.text
    , Font.size 14
    , paddingXY 12 8
    , Border.width 1
    , Border.color p.border
    , Border.rounded radiusSm
    , transitionAttr
    , Element.focused [ Border.color p.accentBorder ]
    ]


grid2 : Bool -> Int -> List (Element msg) -> Element msg
grid2 isSingleCol gap items =
    if isSingleCol then
        column [ width fill, spacing gap ] items

    else
        column [ width fill, spacing gap ]
            (pairUp items
                |> List.map
                    (\( left, maybeRight ) ->
                        row [ width fill, spacing gap ]
                            [ el [ width fill, height fill, alignTop ] left
                            , case maybeRight of
                                Just right ->
                                    el [ width fill, height fill, alignTop ] right

                                Nothing ->
                                    el [ width fill ] none
                            ]
                    )
            )


pairUp : List a -> List ( a, Maybe a )
pairUp list =
    case list of
        [] ->
            []

        [ x ] ->
            [ ( x, Nothing ) ]

        x :: y :: rest ->
            ( x, Just y ) :: pairUp rest


skeletonBlock : Palette -> Int -> Element msg
skeletonBlock p h =
    el
        [ width (fill |> maximum readingWidth)
        , centerX
        , height (px h)
        , Background.color p.bgElevated
        , Border.width 1
        , Border.color p.border
        , Border.rounded radius
        , Element.htmlAttribute (Attr.class "skeleton-block")
        , Element.htmlAttribute (Attr.attribute "aria-busy" "true")
        , Element.htmlAttribute (Attr.attribute "aria-label" "Loading")
        ]
        none


emptyState : Palette -> String -> Element msg
emptyState p message =
    el
        [ width fill
        , padding 32
        , Background.color p.bgElevated
        , Border.width 1
        , Border.color p.border
        , Border.rounded radius
        , Font.color p.textMuted
        , Font.size 14
        , Font.center
        ]
        (text message)


notFoundView : Palette -> { title : String, body : String, backUrl : String, backLabel : String } -> Element msg
notFoundView p cfg =
    column
        [ width (fill |> maximum 520)
        , centerX
        , paddingXY 20 80
        , spacing 16
        ]
        [ el
            [ Font.size 26
            , Font.bold
            , Font.color p.text
            , Element.htmlAttribute (Attr.style "letter-spacing" "-0.025em")
            ]
            (text cfg.title)
        , Element.paragraph
            [ Font.size 15
            , Font.color p.textMuted
            ]
            [ text cfg.body ]
        , el [ paddingXY 0 6 ]
            (primaryLink p { url = cfg.backUrl, label = cfg.backLabel })
        ]

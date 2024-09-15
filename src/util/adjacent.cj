package cjgeohash.util

import cjgeohash.api.Position
import std.math
import std.unittest

public abstract class Adjacent {
    public static let BOTTOM: String = "bottom"

    public static let BOTTOM_BOTTOM: String = "bottom_bottom"

    public static let BOTTOM_LEFT: String = "bottomleft"

    public static let BOTTOM_LEFT_BOTTOM: String = "bottomleft_bottom"

    public static let BOTTOM_LEFT_BOTTOM_LEFT: String = "bottomleft_bottom_left"

    public static let BOTTOM_LEFT_LEFT: String = "bottomleft_left"

    public static let BOTTOM_RIGHT: String = "bottomright"

    public static let BOTTOM_RIGHT_BOTTOM: String = "bottomright_bottom"

    public static let BOTTOM_RIGHT_BOTTOM_RIGHT: String = "bottomright_bottom_right"

    public static let BOTTOM_RIGHT_RIGHT: String = "bottomright_right"

    public static let CENTER: String = "center"

    public static let EVEN: String = "even"

    public static let LEFT: String = "left"

    public static let LEFT_LEFT: String = "left_left"

    public static let ODD: String = "odd"

    public static let RIGHT: String = "right"

    public static let RIGHT_RIGHT: String = "right_right"

    public static let TOP: String = "top"

    public static let TOP_LEFT: String = "topleft"

    public static let TOP_LEFT_LEFT: String = "topleft_left"

    public static let TOP_LEFT_TOP: String = "topleft_top"

    public static let TOP_LEFT_TOP_LEFT: String = "topleft_top_left"

    public static let TOP_RIGHT: String = "topright"

    public static let TOP_RIGHT_RIGHT: String = "topright_right"

    public static let TOP_RIGHT_TOP: String = "topright_top"

    public static let TOP_RIGHT_TOP_RIGHT: String = "topright_top_right"

    public static let TOP_TOP: String = "top_top"
}
package cjgeohash.util

import cjgeohash.api.Position
import std.math
import std.unittest
import std.collection.*

public class Borders {
    public static let borders: HashMap<String, HashMap<String, String>> = HashMap<String, HashMap<String, String>>()

    private static let BOTTOM_LEFT: String = "028b"

    private static let LEFT_BOTTOM: String = "0145hjnp"

    private static let RIGHT_TOP: String = "bcfguvyz"

    private static let TOP_RIGHT: String = "prxz"

    static var right: HashMap<String, String> = HashMap<String, String>()

    static var left: HashMap<String, String> = HashMap<String, String>()

    static var top: HashMap<String, String> = HashMap<String, String>()

    static var bottom: HashMap<String, String> = HashMap<String, String>()

    public static func border_put(direction: String): HashMap<String, String> {
        right.add(Adjacent.EVEN, Borders.RIGHT_TOP)
        right.add(Adjacent.ODD, Borders.TOP_RIGHT)

        left.add(Adjacent.EVEN, Borders.LEFT_BOTTOM)
        left.add(Adjacent.ODD, Borders.BOTTOM_LEFT)

        top.add(Adjacent.EVEN, Borders.TOP_RIGHT)
        top.add(Adjacent.ODD, Borders.RIGHT_TOP)

        bottom.add(Adjacent.EVEN, Borders.BOTTOM_LEFT)
        bottom.add(Adjacent.ODD, Borders.LEFT_BOTTOM)

        borders.add(Adjacent.TOP, right)
        borders.add(Adjacent.BOTTOM, left)
        borders.add(Adjacent.RIGHT, top)
        borders.add(Adjacent.LEFT, bottom)
        let target: HashMap<String, String> = Borders.borders.get(direction).getOrThrow()
        return target
    }
}

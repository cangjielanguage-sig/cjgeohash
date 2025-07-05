package cjgeohash.util

import cjgeohash.api.Position
import std.math
import std.unittest
import std.collection.*

public class Neighbors {
    private static let BOTTOM_LEFT: String = "14365h7k9dcfesgujnmqp0r2twvyx8zb"

    private static let LEFT_BOTTOM: String = "238967debc01fg45kmstqrwxuvhjyznp"

    public static var neighbors: HashMap<String, HashMap<String, String>> = HashMap<String, HashMap<String, String>>()

    private static let RIGHT_TOP: String = "bc01fg45238967deuvhjyznpkmstqrwx"

    private static let TOP_RIGHT: String = "p0r21436x8zb9dcf5h7kjnmqesgutwvy"

    static var right: HashMap<String, String> = HashMap<String, String>()
    static var left: HashMap<String, String> = HashMap<String, String>()
    static var top: HashMap<String, String> = HashMap<String, String>()
    static var bottom: HashMap<String, String> = HashMap<String, String>()

    public static func neighbor_put(direction: String): HashMap<String, String> {
        right.add(Adjacent.EVEN, Neighbors.RIGHT_TOP)
        right.add(Adjacent.ODD, Neighbors.TOP_RIGHT)

        left.add(Adjacent.EVEN, Neighbors.LEFT_BOTTOM)
        left.add(Adjacent.ODD, Neighbors.BOTTOM_LEFT)

        top.add(Adjacent.EVEN, Neighbors.TOP_RIGHT)
        top.add(Adjacent.ODD, Neighbors.RIGHT_TOP)

        bottom.add(Adjacent.EVEN, Neighbors.BOTTOM_LEFT)
        bottom.add(Adjacent.ODD, Neighbors.LEFT_BOTTOM)
        neighbors.add(Adjacent.TOP, right)
        neighbors.add(Adjacent.BOTTOM, left)
        neighbors.add(Adjacent.RIGHT, top)
        neighbors.add(Adjacent.LEFT, bottom)
        let target: HashMap<String, String> = Neighbors.neighbors.get(direction).getOrThrow()
        return target
    }
}

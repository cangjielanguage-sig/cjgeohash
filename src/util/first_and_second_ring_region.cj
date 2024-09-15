package cjgeohash.util

public class FirstAndSecondRingRegion <: FirstRingRegion {
    private var eastEast: String

    private var eastNorthEast: String

    private var eastSouthEast: String

    private var northEastNorthEast: String

    private var northNorth: String

    private var northNorthEast: String

    private var northNorthWest: String

    private var northWestNorthWest: String

    private var southEastSouthEast: String

    private var southSouth: String

    private var southSouthEast: String

    private var southSouthWest: String

    private var southWestSouthWest: String

    private var westNorthWest: String

    private var westSouthWest: String

    private var westWest: String

    public func getEastEast(): String {
        return eastEast
    }

    public func getEastNorthEast(): String {
        return eastNorthEast
    }

    public func getEastSouthEast(): String {
        return eastSouthEast
    }

    public func getNorthEastNorthEast(): String {
        return northEastNorthEast
    }

    public func getNorthNorth(): String {
        return northNorth
    }

    public func getNorthNorthEast(): String {
        return northNorthEast
    }

    public func getNorthNorthWest(): String {
        return northNorthWest
    }

    public func getNorthWestNorthWest(): String {
        return northWestNorthWest
    }

    public func getSouthEastSouthEast(): String {
        return southEastSouthEast
    }

    public func getSouthSouth(): String {
        return southSouth
    }

    public func getSouthSouthEast(): String {
        return southSouthEast
    }

    public func getSouthSouthWest(): String {
        return southSouthWest
    }

    public func getSouthWestSouthWest(): String {
        return southWestSouthWest
    }

    public func getWestNorthWest(): String {
        return westNorthWest
    }

    public func getWestSouthWest(): String {
        return westSouthWest
    }

    public func getWestWest(): String {
        return westWest
    }

    public FirstAndSecondRingRegion(geohash: String) {
        super(geohash)
        northNorth = GeoHashExtensions.getAdjacent(geohash, Adjacent.TOP, Adjacent.TOP)
        northNorthWest = GeoHashExtensions.getAdjacent(geohash, Adjacent.TOP, Adjacent.LEFT, Adjacent.TOP)
        northWestNorthWest = GeoHashExtensions.getAdjacent(geohash, Adjacent.TOP, Adjacent.LEFT, Adjacent.TOP,
            Adjacent.LEFT)
        westNorthWest = GeoHashExtensions.getAdjacent(geohash, Adjacent.TOP, Adjacent.LEFT, Adjacent.LEFT)
        northNorthEast = GeoHashExtensions.getAdjacent(geohash, Adjacent.TOP, Adjacent.RIGHT, Adjacent.TOP)
        northEastNorthEast = GeoHashExtensions.getAdjacent(geohash, Adjacent.TOP, Adjacent.RIGHT, Adjacent.TOP,
            Adjacent.RIGHT)
        eastNorthEast = GeoHashExtensions.getAdjacent(geohash, Adjacent.TOP, Adjacent.RIGHT, Adjacent.RIGHT)
        eastEast = GeoHashExtensions.getAdjacent(geohash, Adjacent.RIGHT, Adjacent.RIGHT)
        eastSouthEast = GeoHashExtensions.getAdjacent(geohash, Adjacent.BOTTOM, Adjacent.RIGHT, Adjacent.RIGHT)
        southSouthEast = GeoHashExtensions.getAdjacent(geohash, Adjacent.BOTTOM, Adjacent.RIGHT, Adjacent.BOTTOM)
        southEastSouthEast = GeoHashExtensions.getAdjacent(geohash, Adjacent.BOTTOM, Adjacent.RIGHT, Adjacent.BOTTOM,
            Adjacent.RIGHT)
        southSouth = GeoHashExtensions.getAdjacent(geohash, Adjacent.BOTTOM, Adjacent.BOTTOM)
        southSouthWest = GeoHashExtensions.getAdjacent(geohash, Adjacent.BOTTOM, Adjacent.LEFT, Adjacent.BOTTOM)
        southWestSouthWest = GeoHashExtensions.getAdjacent(geohash, Adjacent.BOTTOM, Adjacent.LEFT, Adjacent.BOTTOM,
            Adjacent.LEFT)
        westSouthWest = GeoHashExtensions.getAdjacent(geohash, Adjacent.BOTTOM, Adjacent.LEFT, Adjacent.LEFT)
        westWest = GeoHashExtensions.getAdjacent(geohash, Adjacent.LEFT, Adjacent.LEFT)
    }

    public func clone(): FirstAndSecondRingRegion {
        return FirstAndSecondRingRegion(getCenter())
    }

    public func isEqual(expected: FirstAndSecondRingRegion): Bool {
        var judge: Bool
        if (expected.eastEast == this.eastEast && expected.eastNorthEast == this.eastNorthEast &&
            expected.eastSouthEast == this.eastSouthEast && expected.northEastNorthEast == this.northEastNorthEast &&
            expected.northNorth == this.northNorth && expected.northNorthEast == this.northNorthEast &&
            expected.northNorthWest == this.northNorthWest && expected.northWestNorthWest == this.northWestNorthWest
            && expected.southEastSouthEast == this.southEastSouthEast && expected.southSouth == this.southSouth &&
            expected.southSouthEast == this.southSouthEast && expected.southSouthWest == this.southSouthWest &&
            expected.southWestSouthWest == this.southWestSouthWest && expected.westNorthWest == this.westNorthWest &&
            expected.westSouthWest == this.westSouthWest && expected.westWest == this.westWest) {
            return true
        } else {
            return false
        }
    }
}

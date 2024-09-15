package cjgeohash.util

public open class FirstRingRegion {
    private let center: String

    private let east: String

    private let north: String

    private let northEast: String

    private let northWest: String

    private let south: String

    private let southEast: String

    private let southWest: String

    private let west: String

    public func getCenter(): String {
        return center;
    }

    public func getEast(): String {
        return east;
    }

    public func getNorth(): String {
        return north;
    }

    public func getNorthEast(): String {
        return northEast;
    }

    public func getNorthWest(): String {
        return northWest;
    }

    public func getSouth(): String {
        return south;
    }

    public func getSouthEast(): String {
        return southEast;
    }

    public func getSouthWest(): String {
        return southWest;
    }

    public func getWest(): String {
        return west;
    }

    public init(geohash: String) {
        this.center = geohash

        this.east = GeoHashExtensions.getAdjacent(geohash, Adjacent.RIGHT)
        this.west = GeoHashExtensions.getAdjacent(geohash, Adjacent.LEFT)
        this.north = GeoHashExtensions.getAdjacent(geohash, Adjacent.TOP)
        this.south = GeoHashExtensions.getAdjacent(geohash, Adjacent.BOTTOM)
        this.southEast = GeoHashExtensions.getAdjacent(this.south, Adjacent.RIGHT)
        this.northEast = GeoHashExtensions.getAdjacent(this.north, Adjacent.RIGHT)
        this.northWest = GeoHashExtensions.getAdjacent(this.north, Adjacent.LEFT)
        this.southWest = GeoHashExtensions.getAdjacent(this.south, Adjacent.LEFT)
    }

    public open func clone(): FirstRingRegion {
        return FirstRingRegion(getCenter())
    }

    public open func isEqual(expected: FirstRingRegion): Bool {
        var judge: Bool
        if (expected.center == this.center && expected.east == this.east && expected.north == this.north &&
            expected.northEast == this.northEast
            && expected.northWest == this.northWest && expected.south == this.south && expected.southEast == this.
            southEast && expected.southWest == this.southWest && expected.west == this.west) {
            return true
        } else {
            return false
        }
    }
}

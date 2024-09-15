package cjgeohash.util

import cjgeohash.api.Position
import std.math.*
import std.math.numeric.*
import std.unittest

public class GeoHashPoint <: Point {
    public static let GEOHASH_KEY: String = "GEOHASH_KEY"
    public GeoHashPoint(latitude: Float64, longitude: Float64) {
        super(latitude, longitude)
    }

    public init(position: Position) {
        this(position.getLatitude(), position.getLongitude())
    }

    public init(geohash: String) {
        super(GeoHashExtensions.decode(geohash)[0], GeoHashExtensions.decode(geohash)[1])
    }

    public func clone(): GeoHashPoint {
        var geo: GeoHashPoint = GeoHashPoint(getLatitude(), getLongitude())
        return geo
    }

    public func getGeohash(): String {
        return GeoHashExtensions.encode(getLatitude(), getLongitude())
    }

    public func getLat(): Decimal {
        return Decimal(getLatitude())
    }

    public func getLng(): Decimal {
        return Decimal(getLongitude())
    }

    public func tostring(): String {
        var buffer: String = ""
        buffer + ("[GeoHashPoint:")
        buffer + (super.toString())
        buffer + ("   Geohash : ")
        buffer + (getGeohash())
        buffer + ("]")
        return buffer
    }
}

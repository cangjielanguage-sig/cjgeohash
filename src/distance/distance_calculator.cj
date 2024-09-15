package cjgeohash.distance

import std.math.*
import cjgeohash.api.Position
import cjgeohash.util.GeoHashPoint

public class DistanceCalculator {
    public static func distance(startLatitude: Float64, startLongitude: Float64, endLatitude: Float64,
        endLongitude: Float64, measuringUnit: MeasuringUnit): Float64 {
        let theta = toRadians(startLongitude - endLongitude)
        let latitudePoint1 = toRadians(startLatitude)
        let latitudePoint2 = toRadians(endLatitude)
        var distance = sin(latitudePoint1) * sin(latitudePoint2) + cos(latitudePoint1) * cos(latitudePoint2) * cos(
            theta)
        distance = toDegrees(acos(distance)) * 60.0 * 1.1515
        return distance * MeasuringUnit.getFactor(measuringUnit)
    }

    public static func distanceBetweenPoints(start: Position, end: Position, measuringUnit: MeasuringUnit): Float64 {
        return distance(start.getLatitude(), start.getLongitude(), end.getLatitude(), end.getLongitude(), measuringUnit)
    }

    public static func distanceBetweenPoints(startGeohashValue: String, endGeohashValue: String,
        measuringUnit: MeasuringUnit): Float64 {
        return distanceBetweenPoints(GeoHashPoint(startGeohashValue), GeoHashPoint(endGeohashValue), measuringUnit)
    }

    public static func toRadians(degrees: Float64): Float64 {
        return degrees * 0.017453292519943295
    }

    public static func toDegrees(radians: Float64): Float64 {
        return radians * 57.29577951308232
    }
}

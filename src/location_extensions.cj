package cjgeohash

import cjgeohash.api.Position
import std.collection.*
import cjgeohash.distance.*
import std.sort.*

public class LocationExtensions {
    public static func getDistancePoints(startPoint: Position, geohashes: ArrayList<Position>,
        measuringUnit: MeasuringUnit): ArrayList<DistancePoint> {
        let distancePoints: ArrayList<DistancePoint> = ArrayList<DistancePoint>()
        for (geoHashPoint in geohashes) {
            let distancePoint: DistancePoint = DistancePoint(geoHashPoint,
                DistanceCalculator.distanceBetweenPoints(startPoint, geoHashPoint, measuringUnit))
            distancePoints.append(distancePoint)
        }
        return distancePoints
    }

    public static func sortByDistancePoint(distancePoints: ArrayList<DistancePoint>): ArrayList<DistancePoint> {
        if (distancePoints.size > 1) {
            for (i in 0..=distancePoints.size - 2) {
                for (j in i + 1..=distancePoints.size - 1) {
                    if (distancePoints[i].compare(distancePoints[j]) == Ordering.GT) {
                        var tar: DistancePoint = DistancePoint(distancePoints[i].getDistance(),
                            distancePoints[i].getPoint())
                        distancePoints[i].setDistance(distancePoints[j].getDistance())
                        distancePoints[i].setPoint(distancePoints[j].getPoint())
                        distancePoints[j].setDistance(tar.getDistance())
                        distancePoints[j].setPoint(tar.getPoint())
                    }
                }
            }
        }
        return distancePoints
    }

    public static func sortByDistance(startPoint: Position, geohashes: ArrayList<Position>, measuringUnit: MeasuringUnit): ArrayList<Position> {
        var distancePoints: ArrayList<DistancePoint> = getDistancePoints(startPoint, geohashes, measuringUnit)
        distancePoints = sortByDistancePoint(distancePoints)
        var geosorted: ArrayList<Position> = ArrayList<Position>()
        for (i in distancePoints) {
            geosorted.append(i.getPoint())
        }
        return geosorted
    }

    public static func sortByDistanceInMeters(startPoint: Position, geohashes: ArrayList<Position>): ArrayList<Position> {
        return sortByDistance(startPoint, geohashes, METER)
    }
}

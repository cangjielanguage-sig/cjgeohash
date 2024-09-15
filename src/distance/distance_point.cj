package cjgeohash.distance

import std.math.*
import cjgeohash.api.*
import cjgeohash.util.*

public class DistancePoint <: Comparable<DistancePoint> {
    private var point: Position
    private var distance: Float64
    public init(distance: Float64, point: Position) {
        this.point = point
        this.distance = distance
    }

    public init(point: Position, distance: Float64) {
        this.point = point
        this.distance = distance
    }

    public func getDistance(): Float64 {
        return distance
    }

    public func setDistance(distance: Float64): Unit {
        this.distance = distance
    }

    public func getPoint(): Position {
        return point
    }

    public func setPoint(point: Position): Unit {
        this.point = point
    }

    public func compare(that: DistancePoint): Ordering {
        return distance.compare(that.distance)
    }

    public operator func !=(rhs: DistancePoint): Bool {
        return distance != rhs.distance
    }

    public operator func ==(rhs: DistancePoint): Bool {
        return distance == rhs.distance
    }

    public operator func >(rhs: DistancePoint): Bool {
        return distance > rhs.distance
    }

    public operator func <(rhs: DistancePoint): Bool {
        return distance < rhs.distance
    }

    public operator func >=(rhs: DistancePoint): Bool {
        return distance >= rhs.distance
    }

    public operator func <=(rhs: DistancePoint): Bool {
        return distance <= rhs.distance
    }
}

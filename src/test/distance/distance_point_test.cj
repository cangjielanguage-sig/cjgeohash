package cjgeohash.test.distance

import cjgeohash.distance.DistanceCalculator
import cjgeohash.distance.DistancePoint
import cjgeohash.util.GeoHashPoint
import cjgeohash.util.Point
import cjgeohash.util.GeoHashExtensions
import cjgeohash.util.Adjacent
import cjgeohash.api.Position
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*

@Test
public class DistancePointTest {
    @TestCase
    func testCompareTo() {
        let expected: Bool
        let actual: Ordering
        var point: Position
        var distance: Float64

        point = Point(20.0, 0.1)
        distance = 1000.0
        let distancePoint: DistancePoint = DistancePoint(point, distance)
        point = Point(3.5, 0.2)
        distance = 20.0
        let anotherPoint: DistancePoint = DistancePoint(point, distance)

        actual = distancePoint.compare(anotherPoint)
        expected = actual == Ordering.GT
        @Expect(expected)
    }

    @TestCase
    func testEqualsObject() {
        var point: Position
        var distance: Float64
        point = Point(20.0, 0.1)
        distance = 1000.0
        let expected: DistancePoint = DistancePoint(point, distance)

        point = Point(3.5, 0.2)
        distance = 20.0
        let actual: DistancePoint = DistancePoint(point, distance)

        @Expect(!refEq(expected, actual))

        point = Point(20.0, 0.1)
        distance = 1000.0
        let distancePoint: DistancePoint = DistancePoint(point, distance)
        @Expect(expected == distancePoint)
    }
}

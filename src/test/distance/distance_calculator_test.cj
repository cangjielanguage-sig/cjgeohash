package cjgeohash.test.distance

import std.collection.*
import std.unittest.*
import std.unittest.testmacro.*
import cjgeohash.distance.*
import cjgeohash.util.*
import cjgeohash.api.*
import cjgeohash.test.util.*

@Test
class DistanceCalculatorTest {
    @TestCase
    func testDistanceBetweenPointsPositionPositionMeasuringUnit() {
        let actual: Float64
        let expected: Float64

        let alterTeichwegGeohash: String = "u1x0v54rmjwej"
        let coordinates: Array<Float64> = GeoHashExtensions.decodeAndRound(alterTeichwegGeohash)
        let alterTeichweg: Position = Point(coordinates[0], coordinates[1])
        let ludwigsburg: Position = GeoHashPoint(48.889380, 9.190459)

        actual = DistanceCalculator.distanceBetweenPoints(ludwigsburg, alterTeichweg, KILOMETER)
        expected = 525.875517661088
        @Expect(expected, actual)
    }

    @TestCase
    func testDistanceBetweenPoints() {
        var actual: Float64
        var expected: Float64

        let alterTeichwegGeohash: String = "u1x0v54rmjwej"
        let a: Array<Rune> = alterTeichwegGeohash.toRuneArray()
        let subGeohash_pre: Rune = a[0]
        let subGeohash: String = String(subGeohash_pre)

        var firstRingCells: HashMap<String, String> = GeoHashExtensions.getAllAdjacentAreasMap(subGeohash)
        var ludwigsburg: Position = GeoHashPoint(48.889380, 9.190459)

        var ludwigsburg_geo: GeoHashPoint = GeoHashPoint(ludwigsburg)
        var ludwigsburgGeohash: String = (ludwigsburg_geo).getGeohash()

        actual = DistanceCalculator.distanceBetweenPoints(ludwigsburgGeohash, alterTeichwegGeohash, KILOMETER)
        expected = 525.875517661088
        Exp.ExpectWithPrecision(expected, actual, 0.01)

        actual = DistanceCalculator.distanceBetweenPoints(ludwigsburgGeohash, alterTeichwegGeohash, METER)
        expected = 525875.517737948
        Exp.ExpectWithPrecision(expected, actual, 0.01)

        actual = DistanceCalculator.distanceBetweenPoints(firstRingCells.get(Adjacent.CENTER).getOrThrow(),
            firstRingCells.get(Adjacent.RIGHT).getOrThrow(), KILOMETER)
        expected = 1872.667779425215
        Exp.ExpectWithPrecision(expected, actual, 0.01)

        actual = DistanceCalculator.distanceBetweenPoints(firstRingCells.get(Adjacent.CENTER).getOrThrow(),
            firstRingCells.get(Adjacent.BOTTOM).getOrThrow(), KILOMETER)
        expected = 5003.530963199998
        Exp.ExpectWithPrecision(expected, actual, 0.01)

        actual = DistanceCalculator.distanceBetweenPoints(firstRingCells.get(Adjacent.CENTER).getOrThrow(),
            firstRingCells.get(Adjacent.RIGHT).getOrThrow(), MILE)
        expected = 1010.4891804690958
        Exp.ExpectWithPrecision(expected, actual, 0.01)

        actual = DistanceCalculator.distanceBetweenPoints(firstRingCells.get(Adjacent.CENTER).getOrThrow(),
            firstRingCells.get(Adjacent.BOTTOM).getOrThrow(), MeasuringUnit.MILE)
        expected = 2699.899019999999
        Exp.ExpectWithPrecision(expected, actual, 0.01)
    }
}

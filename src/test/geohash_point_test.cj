package cjgeohash.test

import cjgeohash.util.GeoHashExtensions
import cjgeohash.util.Point
import cjgeohash.util.GeoHashPoint
import std.math.numeric.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
public class GeoHashPointTest {
    @TestCase
    func testCompareTo() {
        var expected: Bool
        var actual: Int64
        var geohash: String
        var o1: GeoHashPoint
        var o2: GeoHashPoint

        geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)

        o1 = GeoHashPoint(geohash)
        o2 = GeoHashPoint(geohash)
        actual = o1.compareTo(o2)
        expected = actual == 0
        @Assert(expected,true)
    }

    @TestCase
    func verifyEqualsHashcodeAndToStringWithClass() {
        var o1: GeoHashPoint = GeoHashPoint(80.0, 70.1)
        var o2: GeoHashPoint = GeoHashPoint(80.0, 70.1)
        var expected = true
        var actual = o1.toString() == o2.toString()
        @Expect(expected,actual)
    }

    @TestCase
    func testGetLat() {
        var actual: Decimal
        var expected: Decimal
        var model: GeoHashPoint
        model = GeoHashPoint(53.5526394, 10.0067103)
        actual = model.getLat()
        expected = Decimal(53.5526394)
        @Expect(expected, actual)
    }

    @TestCase
    func testGetLng() {
        var actual: Decimal
        var expected: Decimal
        var model: GeoHashPoint
        model = GeoHashPoint(53.5526394, 10.0067103)
        actual = model.getLng()
        expected = Decimal(10.0067103)
        @Expect(expected, actual)
    }
}

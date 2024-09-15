package cjgeohash.test

import cjgeohash.util.FirstRingRegion
import std.unittest.*
import std.unittest.testmacro.*

@Test
public class FirstRingRegionTest {
    @TestCase
    func testClone() {
        var actual: FirstRingRegion
        var expected: FirstRingRegion = FirstRingRegion("u1x0etp")
        actual = expected.clone()
        @Expect(true, actual.isEqual(expected))
    }

    @TestCase
    func testEqualsHashcodeAndToString() {
        var expected: Bool
        var actual: Bool
        let first: FirstRingRegion = FirstRingRegion("u1x0etp")
        let second: FirstRingRegion = FirstRingRegion("u1x0etq")
        let third: FirstRingRegion = FirstRingRegion("u1x0etp")
        let fourth: FirstRingRegion = FirstRingRegion("u1x0etp")

        actual = first.isEqual(second)
        expected = false
        @Expect(expected, actual)

        actual = third.isEqual(fourth)
        expected = true
        @Expect(expected,actual)
    }

    @TestCase
    func testGetCenter() {
        var geoHashRegion: FirstRingRegion = FirstRingRegion("u")

        var expected = "u"
        var actual = geoHashRegion.getCenter()
        @Expect(expected, actual)

        geoHashRegion = FirstRingRegion("t")

        expected = "t"
        actual = geoHashRegion.getCenter()
        @Expect(expected, actual)
    }

    @TestCase
    func testGetEast() {
        var geoHashRegion: FirstRingRegion = FirstRingRegion("u")

        var expected = "v";
        var actual = geoHashRegion.getEast()
        @Expect(expected, actual)

        geoHashRegion = FirstRingRegion("t")

        expected = "w"
        actual = geoHashRegion.getEast()
        @Expect(expected, actual)
    }

    @TestCase
    func testGetNorth() {
        var geoHashRegion: FirstRingRegion = FirstRingRegion("u")
        var expected = "h"
        var actual = geoHashRegion.getNorth()
        @Expect(expected, actual)

        geoHashRegion = FirstRingRegion("t")
        expected = "v"
        actual = geoHashRegion.getNorth()
        @Expect(expected, actual)
    }

    @TestCase
    func testGetNorthEast() {
        var geoHashRegion: FirstRingRegion = FirstRingRegion("u")

        var expected = "j";
        var actual = geoHashRegion.getNorthEast();
        @Expect(expected, actual)

        geoHashRegion = FirstRingRegion("t")

        expected = "y"
        actual = geoHashRegion.getNorthEast()
        @Expect(expected, actual)
    }

    @TestCase
    func testGetNorthWest() {
        var geoHashRegion: FirstRingRegion = FirstRingRegion("u")
        var expected = "5"
        var actual = geoHashRegion.getNorthWest()
        @Expect(expected, actual)

        geoHashRegion = FirstRingRegion("t")

        expected = "u"
        actual = geoHashRegion.getNorthWest()
        @Expect(expected, actual)
    }

    @TestCase
    func testGetSouth() {
        var geoHashRegion: FirstRingRegion = FirstRingRegion("u")

        var expected = "s"
        var actual = geoHashRegion.getSouth()
        @Expect(expected, actual)

        geoHashRegion = FirstRingRegion("t")

        expected = "m"
        actual = geoHashRegion.getSouth()
        @Expect(expected, actual)
    }

    @TestCase
    func testGetSouthEast() {
        var geoHashRegion: FirstRingRegion = FirstRingRegion("u")

        var expected = "t"
        var actual = geoHashRegion.getSouthEast()
        @Expect(expected, actual)

        geoHashRegion = FirstRingRegion("t")

        expected = "q"
        actual = geoHashRegion.getSouthEast()
        @Expect(expected, actual)
    }

    @TestCase
    func testGetSouthWest() {
        var geoHashRegion: FirstRingRegion = FirstRingRegion("u")

        var expected = "e";
        var actual = geoHashRegion.getSouthWest()
        @Expect(expected, actual)

        geoHashRegion = FirstRingRegion("t")

        expected = "k"
        actual = geoHashRegion.getSouthWest()
        @Expect(expected, actual)
    }

    @TestCase
    func testGetWest() {
        var geoHashRegion: FirstRingRegion = FirstRingRegion("u")

        var expected = "g"
        var actual = geoHashRegion.getWest()
        @Expect(expected, actual)

        geoHashRegion = FirstRingRegion("t")

        expected = "s"
        actual = geoHashRegion.getWest()
        @Expect(expected, actual)
    }
}

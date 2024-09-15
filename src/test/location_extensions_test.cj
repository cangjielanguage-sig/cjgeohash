package cjgeohash.test

import cjgeohash.util.*
import cjgeohash.api.*
import cjgeohash.distance.DistanceCalculator
import cjgeohash.LocationExtensions
import cjgeohash.test.util.Exp
import cjgeohash.distance.MeasuringUnit
import std.collection.*
import std.unittest.*
import std.unittest.testmacro.*
import std.sort.*
import encoding.json.*
import serialization.serialization.*

@Test
public class LocationExtensionsTest {
    @TestCase
    func testSortByDistance() {
        var geohashes: ArrayList<Position> = ArrayList<Position>()
        geohashes.append(GeoHashPoint("u0vf2w1s5tsy"))
        geohashes.append(GeoHashPoint("u0t3z7cnznrx"))
        geohashes.append(GeoHashPoint("u0td0v9xnz28"))
        var startPoint: Position = GeoHashPoint("u11fyhzqhp3c")

        LocationExtensions.sortByDistance(startPoint, geohashes, METER)

        geohashes = ArrayList<Position>()
        geohashes.append(GeoHashPoint("u0z4")) // below Wuerzburg
        geohashes.append(GeoHashPoint("u1p1")) // right from Bad Hersfeld
        geohashes.append(GeoHashPoint("u28j")) // Ingolstadt
        geohashes.append(GeoHashPoint("u0zc4wp0k")) // Nurremberg at work
        startPoint = GeoHashPoint("u0ww") // Ludwigsburg

        LocationExtensions.sortByDistance(startPoint, geohashes, METER)
    }

    @TestCase
    func testSortByDistanceInMeters() {
        var actual: ArrayList<Position>
        var expected: ArrayList<Position>
        var geohashes: ArrayList<Position> = ArrayList<Position>()
        geohashes.append(GeoHashPoint("u0t3z7cnznrx"))
        geohashes.append(GeoHashPoint("u0td0v9xnz28"))
        geohashes.append(GeoHashPoint("u0vf2w1s5tsy"))
        var startPoint: Position = GeoHashPoint("u11fyhzqhp3c")
        actual = LocationExtensions.sortByDistanceInMeters(startPoint, geohashes)
        expected = ArrayList<Position>(GeoHashPoint("u0vf2w1s5tsy"), GeoHashPoint("u0td0v9xnz28"),
            GeoHashPoint("u0t3z7cnznrx"))
        let arr: ArrayList<Int> = ArrayList<Int>()
        var cur: Int = 0
        for (i in expected) {
            arr.append(cur)
            cur++
        }
        for (i in arr) {
            var judge: Bool = false
            if (expected[i].getLatitude() == actual[i].getLatitude() && expected[i].getLongitude() ==
                actual[i].getLongitude()) {
                judge = true
            }
            @Assert(judge,true)
        }

        geohashes = ArrayList<Position>()
        geohashes.append(GeoHashPoint("u0z4")) // below Wuerzburg
        geohashes.append(GeoHashPoint("u1p1")) // right from Bad Hersfeld
        geohashes.append(GeoHashPoint("u28j")) // Ingolstadt
        geohashes.append(GeoHashPoint("u0zc4wp0k")) // Nurremberg at work
        startPoint = GeoHashPoint("u0ww") // Ludwigsburg

        actual = LocationExtensions.sortByDistanceInMeters(startPoint, geohashes)

        expected = ArrayList<Position>(GeoHashPoint(49.658203125, 10.01953125),
            GeoHashPoint(49.42755460739136, 11.018106937408447), GeoHashPoint(48.779296875, 11.42578125),
            GeoHashPoint(50.888671875, 10.01953125))

        cur = 0
        for (i in expected) {
            arr.append(cur)
            cur++
        }
        for (i in arr) {
            var judge: Bool = false
            Exp.ExpectWithPrecision(expected[i].getLatitude(), actual[i].getLatitude(), 0.01)
            Exp.ExpectWithPrecision(expected[i].getLongitude(), actual[i].getLongitude(), 0.01)
        }
    }

    // /**
    //  * Test method for {@link LocationExtensions}
    //  */
    // @Test(expectedExceptions = { BeanTestException.class, ObjectCreationException.class })
    // public void testWithBeanTester()
    // {
    // 	final BeanTester beanTester = new BeanTester();
    // 	beanTester.testBean(LocationExtensions.class);
    // }

}

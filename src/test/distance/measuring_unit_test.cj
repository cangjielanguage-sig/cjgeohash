package cjgeohash.test.distance

import cjgeohash.distance.MeasuringUnit
import std.unittest.*
import std.unittest.testmacro.*

@Test
public class MeasuringUnitTest {
    @TestCase
    func testGetKILOMETERFactor() {
        var expected: Float64
        var actual: Float64
        actual = MeasuringUnit.getFactor(KILOMETER)
        expected = 1.609344
        @Assert(actual, expected)
    }

    @TestCase
    func testGetMETERFactor() {
        var expected: Float64
        var actual: Float64
        actual = MeasuringUnit.getFactor(METER)
        expected = 1.609344 * 1000.0
        @Assert(actual, expected)
    }

    @TestCase
    func testGetMILEFactor() {
        var expected: Float64
        var actual: Float64
        actual = MeasuringUnit.getFactor(MILE)
        expected = 0.8684
        @Assert(actual, expected)
    }
}

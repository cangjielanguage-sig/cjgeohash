package cjgeohash.test

import cjgeohash.util.FirstAndSecondRingRegion
import std.unittest.*
import std.unittest.testmacro.*

@Test
public class FirstAndSecondRingRegionTest {
    @TestCase
    func testClone() {
        var actual: FirstAndSecondRingRegion
        var expected: FirstAndSecondRingRegion
        expected = FirstAndSecondRingRegion("u1x0etp")
        actual = expected.clone()
        @Expect(true, actual.isEqual(expected))
    }

    @TestCase
    func testEqualsHashcodeAndToString() {
        var expected: Bool
        var actual: Bool
        let first: FirstAndSecondRingRegion = FirstAndSecondRingRegion("u1x0etp")
        let second: FirstAndSecondRingRegion = FirstAndSecondRingRegion("u1x0etq")
        let third: FirstAndSecondRingRegion = FirstAndSecondRingRegion("u1x0etp")
        let fourth: FirstAndSecondRingRegion = FirstAndSecondRingRegion("u1x0etp")

        actual = first.isEqual(second)
        expected = false
        @Expect(expected, actual)

        actual = third.isEqual(fourth)
        expected = true
        @Expect(expected,actual)
    }
}

package cjgeohash.test.model

import cjgeohash.model.Section
import cjgeohash.model.SectionComparator
import std.unittest.*
import std.unittest.testmacro.*

@Test
public class SectionTest {
    @TestCase
    func testIsBetween() {
        var expected: Bool
        var actual: Bool
        var section: Section
        var other: Section

        section = Section(23, 45)
        other = Section(22, 44)

        actual = section.isBetweenSecond(other)
        expected = false
        @Expect(expected, actual)

        section = Section(23, 45)
        other = Section(23, 45)

        actual = section.isBetweenSecond(other)
        expected = true
        @Expect(expected, actual)

        section = Section(23, 45)
        other = Section(24, 44)

        actual = section.isBetweenSecond(other)
        expected = true
        @Expect(expected, actual)

        section = Section(23, 45)
        other = Section(23, 46)

        actual = section.isBetweenSecond(other)
        expected = false
        @Expect(expected, actual)

        section = Section(23, 45)
        other = Section(24, 46)

        actual = section.isBetweenSecond(other)
        expected = false
        @Expect(expected, actual)
    }

    @TestCase
    func testIsBetweenIntIntIntBooleanBoolean() {
        var expected: Bool
        var actual: Bool
        var min: Int
        var max: Int
        var index: Int
        let primitiveOne: Int = 1
        var includeMin: Bool
        var includeMax: Bool
        min = 0
        max = 10
        // first test case
        index = min
        includeMin = false
        includeMax = false
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        for (index in min + primitiveOne..max) {
            actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
            expected = true
            @Expect(actual, expected)
        }

        index = max
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)

        index = min - primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        index = max + primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)

        index = min
        includeMin = true
        includeMax = true
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = true
        @Expect(actual, expected)
        for (index in min + primitiveOne..max) {
            actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
            expected = true
            @Expect(actual, expected)
        }

        index = max
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = true
        @Expect(actual, expected)

        index = min - primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        index = max + primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)

        index = min
        includeMin = false
        includeMax = true
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        for (index in min + primitiveOne..max) {
            actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
            expected = true
            @Expect(actual, expected)
        }

        index = max
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = true
        @Expect(actual, expected)
        index = min - primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        index = max + primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)

        index = min
        includeMin = true
        includeMax = false
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = true
        @Expect(actual, expected)

        for (index in min + primitiveOne..max) {
            actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
            expected = true
            @Expect(actual, expected)
        }
        index = max
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        index = min - primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        index = max + primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
    }

    @TestCase
    func verifyEqualsHashcodeAndToStringWithClass() {
        var section: Section
        var other: Section
        section = Section(22, 44)
        other = Section(22, 44)
        let sec: SectionComparator = SectionComparator()
        let actual = sec.compare(section, other)
        let expected: Int = 0
        @Expect(expected, actual)
    }
}

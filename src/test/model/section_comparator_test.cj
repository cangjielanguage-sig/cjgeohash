package cjgeohash.test.model

import cjgeohash.model.SectionComparator
import cjgeohash.model.Section
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*

// @Test
public class SectionComparatorTest {
    var first: Section = Section(10, 12)
    var fourth: Section = Section(0, 2)
    var second: Section = Section(8, 13)
    var third: Section = Section(17, 19)

    protected func newActualList(): ArrayList<Section> {
        var actual: ArrayList<Section> = ArrayList([first, second, third, fourth])
        return actual
    }

    /*
    因为这个函数暂未使用，所以这里注释掉
    */
    // protected func newComparator(): SectionComparator {
    //     return SectionComparator()
    // }

    protected func newExpectedSortedList(): ArrayList<Section> {
        var expected: ArrayList<Section> = ArrayList([third, first, second, fourth]) //降序排列
        return expected
    }

    protected func newExpectedUnsortedList(): ArrayList<Section> {
        var expected: ArrayList<Section> = ArrayList([first, second, third, fourth])
        return expected
    }

    public func newO1Equal(): Section {
        return Section(0, 2)
    }

    public func newO1GreaterThan(): Section {
        return Section(0, 2)
    }

    public func newO1LessThan(): Section {
        return Section(1, 2)
    }

    public func newO2Equal(): Section {
        return newO1Equal()
    }

    public func newO2GreaterThan(): Section {
        return Section(1, 2)
    }

    public func newO2LessThan(): Section {
        return Section(0, 2)
    }
}

@Test
func testCompare():Unit {
    // super.testCompare()
    var sectionComparatorTest=SectionComparatorTest()
    var actual: ArrayList<Section>
    var expected: ArrayList<Section>
    actual = sectionComparatorTest.newActualList()
    expected = sectionComparatorTest.newExpectedUnsortedList()
    for (i in 0..actual.size) {
        @Expect(expected[i].getEnd(), actual[i].getEnd())
        @Expect(expected[i].getStart(), actual[i].getStart())
    }
    var sec: SectionComparator = SectionComparator()
    sec.sort(actual)
    expected = sectionComparatorTest.newExpectedSortedList()
    for (i in 0..actual.size) {
        @Expect(expected[i].getEnd(), actual[i].getEnd())
        @Expect(expected[i].getStart(), actual[i].getStart())
    }
}

@Test
func testEqual():Unit {
    var sectionComparatorTest=SectionComparatorTest()
    var sec: SectionComparator = SectionComparator()
    var o1 = sectionComparatorTest.newO1Equal()
    var o2 = sectionComparatorTest.newO2Equal()
    var actual = sec.compare(o1, o2)
    var expected = actual == 0
    @Expect(expected)
    o1 = sectionComparatorTest.newO1Equal()
    o2 = o1
    actual = sec.compare(o1, o2)
    expected = actual == 0
    @Expect(expected)
}

@Test
func testGreaterThan():Unit {
    var sectionComparatorTest=SectionComparatorTest()
    var sec: SectionComparator = SectionComparator()
    var o1 = sectionComparatorTest.newO1GreaterThan()
    var o2 = sectionComparatorTest.newO2GreaterThan()
    var actual = sec.compare(o1, o2)

    var expected: Bool = actual > 0
    @Expect(expected)
}

@Test
func testLessThan():Unit {
    var sectionComparatorTest=SectionComparatorTest()
    var sec: SectionComparator = SectionComparator()
    var o1 = sectionComparatorTest.newO1LessThan()
    var o2 = sectionComparatorTest.newO2LessThan()
    var actual = sec.compare(o1, o2)
    // println("actual = ${actual}")
    var expected = actual < 0
    @Expect(expected)
}
package cjgeohash.test.model

import cjgeohash.model.SectionComparator
import cjgeohash.model.Section
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*

@Test
public class SectionComparatorTest {
    var first: Section = Section(10, 12)
    var fourth: Section = Section(0, 2)
    var second: Section = Section(8, 13)
    var third: Section = Section(17, 19)

    protected func newActualList(): ArrayList<Section> {
        var actual: ArrayList<Section> = ArrayList(first, second, third, fourth)
        return actual
    }

    protected func newComparator(): SectionComparator {
        return SectionComparator()
    }

    protected func newExpectedSortedList(): ArrayList<Section> {
        var expected: ArrayList<Section> = ArrayList(third, first, second, fourth) //降序排列
        return expected
    }

    protected func newExpectedUnsortedList(): ArrayList<Section> {
        var expected: ArrayList<Section> = ArrayList(first, second, third, fourth)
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

    @TestCase
    func testCompare() {
        // super.testCompare()
        var actual: ArrayList<Section>
        var expected: ArrayList<Section>
        actual = newActualList()
        expected = newExpectedUnsortedList()
        for (i in 0..actual.size) {
            @Expect(expected[i].getEnd(), actual[i].getEnd())
            @Expect(expected[i].getStart(), actual[i].getStart())
        }
        var sec: SectionComparator = SectionComparator()
        sec.sort(actual)
        expected = newExpectedSortedList()
        for (i in 0..actual.size) {
            @Expect(expected[i].getEnd(), actual[i].getEnd())
            @Expect(expected[i].getStart(), actual[i].getStart())
        }
    }

    @TestCase
    func testEqual() {
        var sec: SectionComparator = SectionComparator()
        var o1 = newO1Equal()
        var o2 = newO2Equal()
        var actual = sec.compare(o1, o2)
        var expected = actual == 0
        @Expect(expected)
        o1 = newO1Equal()
        o2 = o1
        actual = sec.compare(o1, o2)
        expected = actual == 0
        @Expect(expected)
    }

    @TestCase
    func testGreaterThan() {
        var sec: SectionComparator = SectionComparator()
        var o1 = newO1GreaterThan()
        var o2 = newO2GreaterThan()
        var actual = sec.compare(o1, o2)

        var expected: Bool = actual > 0
        @Expect(expected)
    }

    @TestCase
    func testLessThan() {
        var sec: SectionComparator = SectionComparator()
        var o1 = newO1LessThan()
        var o2 = newO2LessThan()
        var actual = sec.compare(o1, o2)
        println("actual = ${actual}")
        var expected = actual < 0
        @Expect(expected)
    }

    // @TestCase
    // func testWithBeanTester()
    // {
    // 	final BeanTester beanTester = new BeanTester();
    // 	beanTester.testBean(SectionComparator.class);
    // }
}

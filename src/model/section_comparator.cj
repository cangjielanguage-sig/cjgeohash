package cjgeohash.model

import std.collection.*

public class SectionComparator {
    public func compare(object: Section, compareWithObject: Section): Int {
        if (object.getStart() == compareWithObject.getStart() && object.getEnd() == compareWithObject.getEnd()) {
            return 0
        }
        let objStart: Int = object.getStart()
        let objEnd: Int = object.getEnd()
        let otherStart: Int = compareWithObject.getStart()
        let otherEnd: Int = compareWithObject.getEnd()

        let objectSum = objStart + objEnd
        let otherSum = otherStart + otherEnd
        if (objStart < otherStart) {
            return 1
        } else if (objStart == otherStart) {
            if (otherSum < objectSum) {
                return 1
            } else if (otherSum > objectSum) {
                return -1
            }
            return 0
        }
        return -1
    }

    //补充的
    public func sort(arr: ArrayList<Section>): Unit //降序排列
    {
        var sec: SectionComparator = SectionComparator()
        for (i in 0..arr.size - 1) {
            for (j in i + 1..arr.size) {
                if (sec.compare(arr[i], arr[j]) == 1) //arr[i] is bigger
                {
                    var temp = Section(arr[i].getStart(), arr[i].getEnd())
                    arr[i] = Section(arr[j].getStart(), arr[j].getEnd())
                    arr[j] = Section(temp.getStart(), temp.getEnd())
                }
            }
        }
    }
}

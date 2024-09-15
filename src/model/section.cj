package cjgeohash.model

import std.collection.*

public class Section {
    //仓颉不支持同名方法拥有静态和非静态两种类型，所以把重载函数改成了静态函数和非静态函数
    public static func isBetweenFirst(min: Int, max: Int, index: Int, includeMin: Bool, includeMax: Bool): Bool {
        if (includeMin && includeMax) {
            if (index >= min && index <= max) {
                return true;
            } else {
                return false;
            }
        }
        if (includeMin && !includeMax) {
            if (index >= min && index < max) {
                return true;
            } else {
                return false;
            }
        }
        if (!includeMin && includeMax) {
            if (index > min && index <= max) {
                return true;
            } else {
                return false;
            }
        }
        if (min < index && index < max) {
            return true;
        } else {
            return false;
        }
    }

    /** The end. */
    private var end: Int = 0

    /** The start. */
    private var start: Int = 0

    public Section(start: Int, end: Int) {
        this.start = start
        this.end = end
    }

    public func getStart(): Int {
        return start
    }

    public func getEnd(): Int {
        return end
    }

    public func isBetweenSecond(other: Section): Bool {
        var start: Bool = isBetweenFirst(this.start, this.end, other.start, true, true)
        var end: Bool = isBetweenFirst(this.start, this.end, other.end, true, true)
        let between: Bool = start && end
        return between
    }

    public func isToLeft(other: Section): Bool {
        var oneAfter: Int = other.getEnd() + 1
        return this.start == oneAfter
    }

    public func isToRight(other: Section): Bool {
        var oneBefore: Int = other.getStart() - 1
        return this.end == oneBefore
    }

    public func merge(other: Section): Section {
        var merged: Section = this
        if (this.isToLeft(other)) {
            merged = Section(other.getStart(), end)
            return merged
        }
        if (this.isToRight(other)) {
            merged = Section(start, other.getEnd())
            return merged
        }
        let overlapsWith: Bool = this.overlapsWith(other)
        if (overlapsWith) {
            if (this.getStart() <= other.getStart()) {
                if (this.getEnd() >= other.getEnd()) {
                    merged = this
                    return merged
                } else {
                    merged = Section(this.getStart(), other.getEnd())
                    return merged
                }
            } else {
                if (this.getEnd() >= other.getEnd()) {
                    merged = Section(other.getStart(), this.getEnd())
                    return merged
                } else {
                    merged = Section(other.getStart(), other.getEnd())
                    return merged
                }
            }
        }
        return merged
    }

    public func overlapsWith(other: Section): Bool {
        return ((this.start <= other.start && this.end >= other.start) || (this.start <= other.end && this.end >= other.
            end)) || ((this.start >= other.start && this.start <= other.end) || (this.end >= other.start && this.end <=
            other.end))
    }
}

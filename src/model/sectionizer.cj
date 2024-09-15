package cjgeohash.model

import std.collection.*
import std.math.*

public class Sectionizer {
    public static const DEFAULT_MAX_ITERATION: Int = 9999
    public let maxIteration: Int
    public Sectionizer() {
        this.maxIteration = DEFAULT_MAX_ITERATION
    }

    public init(maxIteration: Int) {
        this.maxIteration = maxIteration
    }

    private func clean(mergeItems: ArrayList<Section>, toRemove: ArrayList<Section>): ArrayList<Section> {
        var set: ArrayList<Section> = mergeItems
        let mSize: Int = mergeItems.size
        let rSize: Int = toRemove.size
        for (i in 0..mSize) {
            for (j in 0..rSize) {
                if (mergeItems[i].getStart() == toRemove[j].getStart() && mergeItems[i].getEnd() == toRemove[j].getEnd()) {
                    mergeItems.remove(i)
                }
            }
        }
        return set
    }

    private func filterMergedItems(mergedItems: ArrayList<Section>, toRemove: ArrayList<Section>, clonedItem: Section,
        sourceItem: Section): Unit {
        var mergedItem: Section = merge(clonedItem, sourceItem)
        if (!equals(clonedItem, mergedItem)) {
            if (!contains(mergedItems, mergedItem)) {
                mergedItems.append(mergedItem);
            }
            if (!contains(toRemove, clonedItem)) {
                toRemove.append(clonedItem);
            }
            if (!contains(toRemove, sourceItem) && !equals(mergedItem, sourceItem)) {
                toRemove.append(sourceItem);
            }
        } else {
            if (!contains(mergedItems, sourceItem)) {
                mergedItems.append(sourceItem)
            }
        }
    }

    public func merge(items: ArrayList<Section>): ArrayList<Section> {
        var toAdd: ArrayList<Section> = ArrayList<Section>()
        var toRemove: ArrayList<Section> = ArrayList<Section>()
        sort(items)
        var mergedItems: ArrayList<Section> = ArrayList<Section>(items)
        var lastIterated: ArrayList<Section> = ArrayList<Section>(mergedItems)
        var initialSize: Int = mergedItems.size
        var count: Int = 0
        while (count < maxIteration) {
            merge(mergedItems, toAdd, toRemove)
            mergedItems = clean(toAdd, toRemove)
            sort(mergedItems)
            toAdd.clear()
            toRemove.clear()
            let newSize: Int = mergedItems.size
            if (initialSize == newSize && equals(mergedItems, lastIterated)) {
                break
            }
            initialSize = newSize
            lastIterated = ArrayList<Section>(mergedItems)
            count++
        }
        return mergedItems
    }

    private func merge(sourceItems: ArrayList<Section>, mergedItems: ArrayList<Section>, toRemove: ArrayList<Section>): Unit {
        for (clonedItem in sourceItems) {
            processMergedItems(sourceItems, mergedItems, toRemove, clonedItem)
        }
    }

    public func merge(object: Section, other: Section): Section {
        return object.merge(other)
    }

    private func processMergedItems(sourceItems: ArrayList<Section>, mergedItems: ArrayList<Section>,
        toRemove: ArrayList<Section>, clonedItem: Section): Unit {
        for (sourceItem in sourceItems) {
            if (equals(clonedItem, sourceItem)) {
                if (!contains(mergedItems, sourceItem)) {
                    mergedItems.append(sourceItem)
                }
                continue
            }
            filterMergedItems(mergedItems, toRemove, clonedItem, sourceItem)
        }
    }

    protected func sort(list: ArrayList<Section>): Unit {
        let sec: SectionComparator = SectionComparator()
        sec.sort(list)
    }

    protected func equals(object: Section, other: Section): Bool {
        if (object.getStart() == other.getStart() && object.getEnd() == other.getEnd()) {
            return true
        } else {
            return false
        }
    }

    protected func equals(object: ArrayList<Section>, other: ArrayList<Section>): Bool {
        if (object.size != other.size) {
            return false
        }
        for (i in 0..object.size) {
            if (!equals(object[i], other[i])) {
                return false
            }
        }
        return true
    }

    protected func contains(object: ArrayList<Section>, target: Section): Bool {
        for (i in 0..object.size) {
            if (object[i].getStart() == target.getStart() && object[i].getEnd() == target.getEnd()) {
                return true
            }
        }
        return false
    }
}

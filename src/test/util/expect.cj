package cjgeohash.test.util

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

public class Exp {
    public static func ExpectWithPrecision(left: Float64, right: Float64, precision: Float64): Unit {
        @Expect(abs(left - right) < precision)
    }
}

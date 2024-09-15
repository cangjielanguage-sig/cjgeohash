package cjgeohash.util

import cjgeohash.api.Position
import std.math.*
import std.math.numeric.*
import std.unittest

public class GeoHashPoint <: Point {
    public static let GEOHASH_KEY: String = "GEOHASH_KEY"
    public GeoHashPoint(latitude: Float64, longitude: Float64) {
        super(latitude, longitude)
    }

    public init(position: Position) {
        this(position.getLatitude(), position.getLongitude())
    }

    // 构造器：使用 Geohash 编码字符串初始化 GeoHashPoint，通过解码得到纬度和经度  
    public init(geohash: String) {
        super(GeoHashExtensions.decode(geohash)[0], GeoHashExtensions.decode(geohash)[1])
    }
    // 覆盖 Object 类的 clone 方法，创建并返回 GeoHashPoint 的一个浅拷贝  
    public func clone(): GeoHashPoint {
        var geo: GeoHashPoint = GeoHashPoint(getLatitude(), getLongitude())
        return geo
    }

    // 获取当前点的 Geohash 编码  
    public func getGeohash(): String {
        return GeoHashExtensions.encode(getLatitude(), getLongitude())
    }

    public func getLat(): Decimal {
        return Decimal(getLatitude())
    }

    public func getLng(): Decimal {
        return Decimal(getLongitude())
    }

    public func tostring(): String {
        var buffer: String = ""
        buffer + ("[GeoHashPoint:")
        buffer + (super.toString())
        buffer + ("   Geohash : ")
        buffer + (getGeohash())
        buffer + ("]")
        return buffer
    }
}

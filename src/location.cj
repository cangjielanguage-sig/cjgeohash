package cjgeohash

import std.math.*
import cjgeohash.distance.*

/*
因为这来自Java 的com.maxmind.geoip包，所以
*/
public class Location {
    private var countryCode: String
    private var countryName: String
    private var region: String
    private var city: String
    private var postalCode: String
    private var latitude: Float64
    private var longitude: Float64
    private var dma_code: Int
    private var area_code: Int
    private var metro_code: Int

    /*
    private static let EARTH_DIAMETER = 2.0 * 6371.0
    private static let RAD_CONVERT = pi / 180.0
    private static let pi = 3.1415926535897932
    因为RAD_CONVERT,EARTH_DIAMETER,pi暂时未使用，所以这里注释掉
    */

    public init(countryCode: String, countryName: String, region: String, city: String, postalCode: String,
        latitude: Float64, longitude: Float64, dma_code: Int, area_code: Int, metro_code: Int) {
        this.countryCode = countryCode
        this.countryName = countryName
        this.region = region
        this.city = city
        this.postalCode = postalCode
        this.latitude = latitude
        this.longitude = longitude
        this.dma_code = dma_code
        this.area_code = area_code
        this.metro_code = metro_code
    }

    public func getCountryCode(): String {
        return countryCode
    }

    public func setCountryCode(countryCode: String): Unit {
        this.countryCode = countryCode
    }

    public func getCountryName(): String {
        return countryName
    }

    public func setCountryName(countryName: String): Unit {
        this.countryName = countryName
    }

    public func getRegion(): String {
        return region
    }

    public func setRegion(region: String): Unit {
        this.region = region
    }

    public func getCity(): String {
        return city
    }

    public func setCity(city: String): Unit {
        this.city = city
    }

    public func getPostalCode(): String {
        return postalCode
    }

    public func setPostalCode(postalCode: String): Unit {
        this.postalCode = postalCode
    }

    public func getLatitude(): Float64 {
        return latitude
    }

    public func setLatitude(latitude: Float64): Unit {
        this.latitude = latitude
    }

    public func getLongitude(): Float64 {
        return longitude
    }

    public func setLongitude(longitude: Float64): Unit {
        this.longitude = longitude
    }

    public func getDma_code(): Int {
        return dma_code;
    }

    public func setDma_code(dma_code: Int): Unit {
        this.dma_code = dma_code
    }

    public func getArea_code(): Int {
        return area_code;
    }

    public func setArea_code(area_code: Int): Unit {
        this.area_code = area_code
    }

    public func getMetro_code(): Int {
        return metro_code;
    }

    public func setMetro_code(metro_code: Int): Unit {
        this.metro_code = metro_code
    }

    public func distance(loc: Location): Float64 {
        /*
        var delta_lat: Float64
        var delta_lon: Float64
        var temp: Float64
        在项目中无法用到，所以使用弃元代替        
        */
        var _: Float64
        var _: Float64
        var _: Float64

        var lat1: Float64 = latitude
        var lon1: Float64 = longitude
        var lat2: Float64 = loc.latitude
        var lon2: Float64 = loc.longitude

        return DistanceCalculator.distance(lat1, lon1, lat2, lon2, KILOMETER)
    }
}

package cjgeohash.api

import serialization.serialization.*

public abstract class Position {
    public Position(private var latitude: Float64, private var longitude: Float64) {}
	
    public open func getLatitude(): Float64 {
        return this.latitude
    }

    public open func getLongitude(): Float64 {
        return this.longitude
    }

    public open func setLatitude(latitude: Float64): Unit {
        this.latitude = latitude
    }

    public open func setLongitude(longitude: Float64): Unit {
        this.longitude = longitude
    }
}

package cjgeohash.distance

public enum MeasuringUnit {
    | KILOMETER | METER | MILE

    public static func getFactor(enumValue: MeasuringUnit): Float64 {
        let kilometerFactor: Float64 = 1.609344
        let meterFactor: Float64 = 1.609344 * 1000.0
        let mileFactor: Float64 = 0.8684
        let factor = match (enumValue) {
            case KILOMETER => kilometerFactor
            case METER => meterFactor
            case MILE => mileFactor
        }
        return factor
    }
}

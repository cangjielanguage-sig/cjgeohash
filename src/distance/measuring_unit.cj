package cjgeohash.distance

public enum MeasuringUnit {
    | KILOMETER | METER | MILE

    public static func getFactor(enumValue: MeasuringUnit): Float64 {
        let factor = match (enumValue) {
            case KILOMETER => 1.609344
            case METER => 1.609344 * 1000.0
            case MILE => 0.8684
        }
        return factor
    }
}

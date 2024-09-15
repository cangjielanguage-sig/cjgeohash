package cjgeohash.test.distance.enums

public class CS {
    private var alignment: Alignment = WIDTH

    private var characters: Int = 0

    private var size: Float64 = 0.0

    public CS(characters: Int, size: Float64, alignment: Alignment) {
        this.characters = characters
        this.size = size
        this.alignment = alignment
    }

    public func getCS(cellsize: CellSize): CS {
        var cs: CS = match (cellsize) {
            case HEIGHT_1_CELL => CS(1, 5003.53096, Alignment.HEIGHT)
            case HEIGHT_2_CELL => CS(2, 744.37693, Alignment.HEIGHT)
            case HEIGHT_3_CELL => CS(3, 156.36034, Alignment.HEIGHT)
            case HEIGHT_4_CELL => CS(4, 19.54504, Alignment.HEIGHT)
            case HEIGHT_5_CELL => CS(5, 5.88626, Alignment.HEIGHT)
            case HEIGHT_6_CELL => CS(6, 0.61078, Alignment.HEIGHT)
            case HEIGHT_7_CELL => CS(7, 0.15269, Alignment.HEIGHT)
            case HEIGHT_8_CELL => CS(8, 0.01908, Alignment.HEIGHT)
            case HEIGHT_9_CELL => CS(9, 0.00283, Alignment.HEIGHT)
            case WIDTH_1_CELL => CS(1, 4604.31836, Alignment.WIDTH)
            case WIDTH_2_CELL => CS(2, 625.44137, Alignment.WIDTH)
            case WIDTH_3_CELL => CS(3, 103.57409, Alignment.WIDTH)
            case WIDTH_4_CELL => CS(4, 25.66850, Alignment.WIDTH)
            case WIDTH_5_CELL => CS(5, 3.21280, Alignment.WIDTH)
            case WIDTH_6_CELL => CS(6, 0.80315, Alignment.WIDTH)
            case WIDTH_7_CELL => CS(7, 0.10039, Alignment.WIDTH)
            case WIDTH_8_CELL => CS(8, 0.02509, Alignment.WIDTH)
            case WIDTH_9_CELL => CS(9, 0.00477, Alignment.WIDTH)
        }
        return cs
    }
}

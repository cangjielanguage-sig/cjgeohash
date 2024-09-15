<div align="center">
<img alt="" src="doc/readme_image/SimpleIoc.png" width="20%" />
<h1>cjgeohash</h1>
</div>


<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.55.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-100.0%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/state-孵化-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/domain-HOS/Cloud-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="doc/readme_image/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 1 介绍

### 1.1 项目特性

1. 本项目是使用仓颉实现的一个简单的库，可以帮助仓颉开发人员使用GeoHash算法，以便基于自定义维度和经度创建地理代码，将空间划为多个形状。可以应用于从纬度和经度生成GeoHash代码或用GeoHash代码反向生成纬度和经度
2. 该库不依赖其他库
3. 本项目迁移自(https://github.com/astrapi69/jgeohash) 
4. 本项目.您只需在cipm.toml中[dependencies]写入  
cjgeohash = { git = "https://gitcode.com/chipichipi/cjgeohash.git", output-type = "static" }

### 1.2 项目已知问题
1. testEqualsHashcodeAndToString()测试函数没有严格按照原始项目实现。目前相关类没有实现Hashable接口，暂不支持计算hashcode。
2. testWithBeanTester()测试函数因为目前没有Bean类暂未实现。
3. LookupService计划单列项目实现，与此相关的类暂未实现。

### 1.3 项目发现

1. 浮点数在复杂计算后的精确度问题
![1725522239417.png](https://raw.gitcode.com/chipichipi/cjgeohash/attachment/uploads/2ab088e7-050a-44ea-88f0-c614525e4fb7/1725522239417.png '1725522239417.png')
以上为测试代码
![1725522207211.jpg](https://raw.gitcode.com/chipichipi/cjgeohash/attachment/uploads/3bedca3f-5972-4bf3-a822-55794fca3e6d/1725522207211.jpg '1725522207211.jpg')（标红处的下一个数字开始与正确结果（Java代码的运算结果）产生误差）
根据以上代码和测试结果，可以发现Float64类型的对象在复杂计算后精确位最低有两位小数，于是作者在计算误差时设置最大可容忍的精确度为位以降低误差干扰
## <img alt="" src="doc/readme_image/readme-icon-framework.png" style="display: inline-block;" width=3%/> 2 架构

### 2.1 项目结构

```shell
.
├── README.md
├── LICENSE
├── cjpm.toml
|
└── src
	└── api
    	└── position.cj
    └── distance
    	├── distance_calculator.cj
        ├── measuring_unit.cj
        └── distance_point.cj
    └── model
    	├── section.cj
        ├── section_comparator.cj
        └── sectionizer.cj
	└── test					# 测试代码
    	└── distance
        	└── enums
        		├── alignment.cj
            	├── cell_size.cj
            	└── cs.cj
        	├── distance_calculator_test.cj
            ├── measuring_unit_test.cj
            └── distance_point_test.cj
		└── model
        	├── section_comparator_test.cj
        	└── section_test.cj
       	└── util
        	└── exp.cj
		├── first_and_second_ring_region_test.cj
        ├── first_ring_region_test.cj
        ├── geohash_extensions_test.cj
        ├── geohash_point_test.cj
       	├── location_extensions_test.cj
        ├── first_and_second_ring_region_test.cj
       	└── point_test.cj

    └── util             # 核心代码
    	├── adjacent.cj
        ├── borders.cj
        ├── first_and_second_ring_region.cj
        ├── first_ring_region.cj
        ├── geohash_extensions.cj
        ├── geohash_point.cj
        ├── neighbors.cj
        └── point.cj
    └── location.cj
    └── location_extensions.cj
```

### 2.2 关键接口说明

| 名称  | 用途 | 
| --- | --- |
| `public static func distance(startLatitude: Float64, startLongitude: Float64, endLatitude: Float64, endLongitude: Float64, measuringUnit: MeasuringUnit): Float64`  | 计算两个地理坐标点之间的距离，使用给定的测量单位 (measuringUnit)。根据起点和终点的纬度和经度，使用三角函数公式计算大圆距离，并将结果转换为指定测量单位。 |
| `public static func distanceBetweenPoints(start: Position, end: Position, measuringUnit: MeasuringUnit): Float64`  | 计算两个 `Position` 对象之间的地理距离，使用给定的测量单位。通过调用 `distance` 函数进行距离计算。 |
| `public static func distanceBetweenPoints(startGeohashValue: String, endGeohashValue: String, measuringUnit: MeasuringUnit): Float64` | 计算通过 GeoHash 编码表示的两个地理位置之间的距离，并使用给定的测量单位。内部解码 GeoHash 得到地理坐标，并调用 `distanceBetweenPoints` 进行计算。 |
| `public static func toRadians(degrees: Float64): Float64` | 将角度值转换为弧度值，模仿 Java 中的 `toRadians` 函数。 |
| `public static func toDegrees(radians: Float64): Float64` | 将弧度值转换为角度值，模仿 Java 中的 `toDegrees` 函数。 |
| `public init(distance: Float64, point: Position)` | 构造函数，初始化 `DistancePoint` 对象，接收一个距离和一个地理位置点作为参数。 |
| `public func getDistance(): Float64` | 获取 `DistancePoint` 对象的距离值。 |
| `public func setDistance(distance: Float64): Unit` | 设置 `DistancePoint` 对象的距离值。 |
| `public func getPoint(): Position` | 获取 `DistancePoint` 对象中的地理位置点。 |
| `public func setPoint(point: Position): Unit` | 设置 `DistancePoint` 对象中的地理位置点。 |
| `public func compare(that: DistancePoint): Ordering` | 比较当前 `DistancePoint` 对象和另一个 `DistancePoint` 对象的距离值，返回比较结果。 |
| `public operator func !=(rhs: DistancePoint): Bool` | 判断两个 `DistancePoint` 对象的距离值是否不相等。 |
| `public operator func ==(rhs: DistancePoint): Bool` | 判断两个 `DistancePoint` 对象的距离值是否相等。 |
| `public operator func >(rhs: DistancePoint): Bool` | 判断当前 `DistancePoint` 对象的距离值是否大于另一个 `DistancePoint` 对象的距离值。 |
| `public operator func <(rhs: DistancePoint): Bool` | 判断当前 `DistancePoint` 对象的距离值是否小于另一个 `DistancePoint` 对象的距离值。 |
| `public operator func >=(rhs: DistancePoint): Bool` | 判断当前 `DistancePoint` 对象的距离值是否大于或等于另一个 `DistancePoint` 对象的距离值。 |
| `public operator func <=(rhs: DistancePoint): Bool` | 判断当前 `DistancePoint` 对象的距离值是否小于或等于另一个 `DistancePoint` 对象的距离值。 |
| `public static func getFactor(enumValue: MeasuringUnit): Float64` | 根据 `MeasuringUnit` 枚举类型的值返回相应的转换因子。函数通过匹配 `enumValue`，返回对应的公里、米或英里转换因子。 |
| `public func compare(object: Section, compareWithObject: Section): Int` | 比较两个 `Section` 对象，首先比较其起点，若起点相同则比较其起点和终点的和，返回 0 表示相等，返回 1 表示第一个对象大于第二个，返回 -1 表示第一个对象小于第二个。 |
| `public func sort(arr: ArrayList<Section>): Unit` | 对 `Section` 对象数组进行降序排序，通过两两比较的方式对数组中的元素进行交换，使得较大的区段排在前面。 |
| `public static func isBetweenFirst(min: Int, max: Int, index: Int, includeMin: Bool, includeMax: Bool): Bool` | 检查 `index` 是否在 `min` 和 `max` 之间，根据是否包含边界条件来判断。 |
| `public func isBetweenSecond(other: Section): Bool` | 检查当前 `Section` 的区间是否包含 `other` 的区间起点和终点。 |
| `public func isToLeft(other: Section): Bool` | 检查当前 `Section` 是否紧邻 `other` 的左边。 |
| `public func isToRight(other: Section): Bool` | 检查当前 `Section` 是否紧邻 `other` 的右边。 |
| `public func merge(other: Section): Section` | 将两个 `Section` 进行合并，如果它们相邻或重叠，返回合并后的 `Section`。 |
| `public func overlapsWith(other: Section): Bool` | 检查当前 `Section` 是否与 `other` 发生重叠。 |
| `public static func clean(mergeItems: ArrayList<Section>, toRemove: ArrayList<Section>): ArrayList<Section>` | 清理 `mergeItems` 中与 `toRemove` 中匹配的项，返回清理后的 `mergeItems`。 |
|` public static func filterMergedItems(mergedItems: ArrayList<Section>, toRemove: ArrayList<Section>, clonedItem: Section, sourceItem: Section): Unit` | 过滤合并项，将合并后的 `Section` 添加到 `mergedItems` 中并将需要删除的项添加到 `toRemove` 中。 |
|` public static func merge(items: ArrayList<Section>): ArrayList<Section>` | 合并 `Section` 列表，返回合并后的结果，直到达到最大迭代次数或无法进一步合并。 |
|` public static func merge(sourceItems: ArrayList<Section>, mergedItems: ArrayList<Section>, toRemove: ArrayList<Section>): Unit` | 将 `sourceItems` 中的项合并到 `mergedItems` 中，并标记需要删除的项。 |
| `public static func equals(object: Section, other: Section): Bool` | 判断两个 `Section` 是否相等。 |
| `public static func contains(object: ArrayList<Section>, target: Section): Bool` | 判断 `ArrayList` 中是否包含目标 `Section`。 |
| `public static func border_put(direction: String): HashMap<String, String>`  | 根据 `direction` 设置边界映射，将不同方向的边界存入 `borders` 哈希表中，并返回对应方向的边界值。 |
|` public func clone(): FirstAndSecondRingRegion`  | 生成并返回 `FirstAndSecondRingRegion` 对象的克隆版本。 |
| `public func isEqual(expected: FirstAndSecondRingRegion): Bool`  | 比较两个 `FirstAndSecondRingRegion` 对象的各个方向是否相等，返回布尔值。 |
| `public init(geohash: String)`  | 使用传入的 `geohash` 初始化 `FirstAndSecondRingRegion` 对象，并根据其计算周围方向的地理哈希值。 |
| `public func getCenter(): String`  | 返回 `FirstRingRegion` 的中心地理哈希值。 |
| `public func getEast(): String`  | 返回 `FirstRingRegion` 的东侧地理哈希值。 |
| `public func getNorth(): String`  | 返回 `FirstRingRegion` 的北侧地理哈希值。 |
| `public func getNorthEast(): String`  | 返回 `FirstRingRegion` 的东北方向地理哈希值。 |
| `public func getNorthWest(): String`  | 返回 `FirstRingRegion` 的西北方向地理哈希值。 |
| `public func getSouth(): String`  | 返回 `FirstRingRegion` 的南侧地理哈希值。 |
| `public func getSouthEast(): String`  | 返回 `FirstRingRegion` 的东南方向地理哈希值。 |
| `public func getSouthWest(): String`  | 返回 `FirstRingRegion` 的西南方向地理哈希值。 |
| `public func getWest(): String`  | 返回 `FirstRingRegion` 的西侧地理哈希值。 |
| `public init(geohash: String)`  | 使用传入的 `geohash` 初始化 `FirstRingRegion`，并计算其周围方向的地理哈希值。 |
| `public open func clone(): FirstRingRegion`  | 生成并返回 `FirstRingRegion` 对象的克隆版本。 |
| `public open func isEqual(expected: FirstRingRegion): Bool ` | 比较两个 `FirstRingRegion` 对象的所有方向是否相等，返回布尔值。 |
|`public static func decode(geohash: String): Array<Float64>`|将给定的 GeoHash 字符串解码成包含经纬度及其误差的数组。|
|`public static func decodeAndRound(geohash: String): Array<Float64>`|	解码 GeoHash 并根据解码中的误差来四舍五入经纬度到适当的精度。|
|`public static func encode(latitude: Float64, longitude: Float64): String`	|将给定的经纬度转换为 GeoHash 字符串，GeoHash 是一种编码地理位置的方法。|
|`public static func getAdjacent(geohash: String, direction: String): String`|	获取给定 GeoHash 在指定方向上的相邻区域的 GeoHash 编码。|
|`public static func getAdjacent(geohash: String, directions: Array<String>): String`	|根据多个方向依次获取相邻的 GeoHash 区域。|
|`public static func getAllAdjacentAreasList(geohash: String): ArrayList<String>`	|获取给定 GeoHash 周围的 8 个相邻区域的列表。|
|`public static func getAllAdjacentAreasMap(geohash: String): HashMap<String, String>`	|获取给定 GeoHash 周围的 8 个相邻区域的 Map，对应不同方向。|
|`public static func getFirstAndSecondRingRegion(geohash: String): FirstAndSecondRingRegion`	|获取 GeoHash 周围的第一圈和第二圈区域。|
|`public static func getFirstRingRegion(geohash: String): FirstRingRegion`	|获取 GeoHash 周围的第一圈区域。|
|`public static func getLatitude(geohash: String): Float64`	|从 GeoHash 字符串中解码出纬度值。|
|`public static func getLongitude(geohash: String): Float64`	|从 GeoHash 字符串中解码出经度值。|
|`public static func getPrecision(x: Float64, precision: Float64): Float64`	|对给定数值进行指定小数精度的四舍五入。|
|`public static func getTwentyFiveAreasMap(geohash: String): HashMap<String, String>`|	获取包含 GeoHash 自身和周围 24 个区域的 Map，分别表示相应的方向。|
|`public func clone(): GeoHashPoint`	|创建并返回 GeoHashPoint 的一个浅拷贝。|
|`public func getGeohash(): String`	|获取当前点的 Geohash 编码。|
|`public func getLat(): Decimal`	|返回点的纬度值，以 Decimal 格式。|
|`public func getLng(): Decimal`	|返回点的经度值，以 Decimal 格式。|
|`public func tostring(): String`	|返回包含点坐标和 Geohash 编码的字符串表示。|
|`public static func neighbor_put(direction: String): HashMap<String, String>`	|根据给定方向获取相邻区域的映射表。|
|`public func compareTo(other: Point): Int`	|比较当前点与另一个点的纬度和经度，返回比较结果。|
|`public override func setLatitude(latitude: Float64): Unit`	|设置点的纬度值，如果超出范围则抛出异常。|
|`public override func setLongitude(longitude: Float64): Unit`	|设置点的经度值，如果超出范围则抛出异常。|
|`public override func getLatitude(): Float64`	|获取点的纬度值。|
|`public override func getLongitude(): Float64	`|获取点的经度值。|
|`public func toString(): String`	|返回点的纬度和经度的字符串表示。|
|`public static func getDistancePoints(startPoint: Position, geohashes: ArrayList<Position>, measuringUnit: MeasuringUnit): ArrayList<|DistancePoint>`	|计算起始点到多个 GeoHash 点的距离，返回包含距离信息的 DistancePoint 列表。|
|`public static func sortByDistancePoint(distancePoints: ArrayList<DistancePoint>): ArrayList<DistancePoint>`	|根据距离对 DistancePoint 列表进行排序。|
|`public static func sortByDistance(startPoint: Position, geohashes: ArrayList<Position>, measuringUnit: MeasuringUnit): ArrayList<Position>`	|根据起始点，按测量单位对多个 GeoHash 点进行距离排序，返回排序后的点列表。|
|`public static func sortByDistanceInMeters(startPoint: Position, geohashes: ArrayList<Position>): ArrayList<Position>	`|按米为单位，根据距离对多个 GeoHash 点进行排序，返回排序后的点列表。|
|`public static func ExpectWithPrecision(left: Float64, right: Float64, precision: Float64): Unit`|根据输入的精确度来判断误差是否在合理范围内|

## <img alt="" src="doc/readme_image/readme-icon-compile.png" style="display: inline-block;" width=3%/> 3 使用说明

### 3.1 编译构建（Win/Linux/Mac）

```shell
cjpm build
```

### 3.2 功能示例

#### 3.2.1 对DistanceCalculator类的测试

##### 3.2.1.1给出GeoHash值（或坐标）和三种长度单位测试计算球面距离和估算球面距离
```cangjie
	@TestCase
	func testDistance()
	{
		let actual:Float64
		let expected:Float64

		let alterTeichwegGeohash:String = "u1x0v54rmjwej"
		let coordinates:Array<Float64> = GeoHashExtensions.decodeAndRound(alterTeichwegGeohash)
		let alterTeichweg:Position = Point(coordinates[0], coordinates[1])
		let ludwigsburg:Position = GeoHashPoint(48.889380,9.190459)

		actual = DistanceCalculator.distanceBetweenPoints(ludwigsburg, alterTeichweg,
			"KILOMETER")
		//Float64 的精度约为小数点后 15 位，Float32 的精度约为小数点后 6 位，Float16 的精度约为小数点后 3 位。
		expected = 525.900819206552910146
		var actual_bool:Bool = DistanceCalculator.precision_convert(expected, actual, "KILOMETER")
		@Assert(true, actual_bool)
	}
```
##### 3.2.1.2测试 DistanceCalculator.distanceBetweenPoints 方法在不同单位（公里、英里、米）下是否能正确计算两个 GeoHash 字符串表示的地理位置之间的距离
```cangjie
@TestCase
    func testDistanceBetweenPoints() {
        var actual:Float64
		var expected:Float64

		let alterTeichwegGeohash:String = "u1x0v54rmjwej"
        let a:Array<Rune>=alterTeichwegGeohash.toRuneArray()
        let subGeohash_pre:Rune=a[0]
		let subGeohash:String = subGeohash_pre.toString()
        //初始化的问题，把初始化写在函数里面
		var firstRingCells:HashMap<String, String> = GeoHashExtensions.getAllAdjacentAreasMap(subGeohash)
		var ludwigsburg:Position = GeoHashPoint(48.889380,9.190459)
		
        var ludwigsburg_geo:GeoHashPoint=GeoHashPoint(ludwigsburg)
        var ludwigsburgGeohash:String  = (ludwigsburg_geo).getGeohash()
		
		actual = DistanceCalculator.distanceBetweenPoints(ludwigsburgGeohash, alterTeichwegGeohash,
			"KILOMETER")
		expected=525.900819206552910146
		var actual_bool:Bool = DistanceCalculator.precision_convert(expected, actual, "KILOMETER")
		@Assert(true, actual_bool)

		actual = DistanceCalculator.distanceBetweenPoints(ludwigsburgGeohash, alterTeichwegGeohash,
			"MILE")
		expected = 846.3532256774345
		actual_bool = DistanceCalculator.precision_convert(expected, actual, "MILE")
		@Assert(true, actual_bool)

		actual = DistanceCalculator.distanceBetweenPoints(ludwigsburgGeohash, alterTeichwegGeohash,
			"METER")
		expected = 525900.819206552910146
		actual_bool = DistanceCalculator.precision_convert(expected, actual, "METER")
		@Assert(true, actual_bool)
    }
```



#### 3.2.2 测试DistancePoint类

##### 3.2.2.1 测试compareTo方法
```cangjie
	@TestCase
	func testCompareTo()
	{
		var expected:Bool
		var actual:Int
		var distance:Float64

        var point1 =Point(20.0,0.1)
		distance = 1000.0
		let distancePoint:DistancePoint = DistancePoint(distance,point1)
		var point2 = Point(3.5,0.2)
		distance = 20.0
		let anotherPoint:DistancePoint= DistancePoint(distance,point2)

		actual = distancePoint.compareTo(anotherPoint)
		expected = 0 < actual
		@Assert(expected,true)
	}
```
##### 3.2.2.1 测试 DistancePoint 类的构造函数
```cangjie
	@TestCase
	func testConstructors()
	{
		var model:DistancePoint = DistancePoint(Point(0.0,0.0), 1.0)

        let judge:Bool=model is DistancePoint
        @Assert(judge,true)
	}

```
##### 3.2.2.1 测试 DistancePoint 类的相等性
```cangjie
	@TestCase
	func testEqualsObject()
	{
		var point:Position
		var distance:Float64

		var expected:DistancePoint = DistancePoint(Point(20.0,0.1),1000.0)
		var actual:DistancePoint = DistancePoint(Point(3.5,0.2), 20.0)

		var judge:Int64=expected.compareTo(actual)
		@Assert(judge, 1)

		point = Point(20.0,0.1)
		distance = 1000.0
		let distancePoint:DistancePoint = DistancePoint(point, distance)
		var judge2:Int64=expected.compareTo(distancePoint)
		@Assert(judge2, 0)
	}
```



#### 3.2.3 测试GeoHashExtensions类

##### 3.2.3.1 通过几个已知的地理哈希字符串，验证解码后的经纬度坐标是否与预期值一致
```cangjie
@TestCase
	func testDecode()
	{
		var actual:Array<Float64>
		var geohash:String
        var expected = ArrayList<Float64>()//ArrayList初始化时可以固定长度，Array不行

		geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)
		expected.append(53.55263943783939)
		expected.append(10.006710458546877)
		actual = GeoHashExtensions.decode(geohash)
		@Assert(expected[0], actual[0])
		@Assert(expected[1], actual[1])

		geohash = GeoHashExtensions.encode(30.0, -90.0)
		expected[0] = 29.999999972060323
		expected[1] = -90.00000016763806
		actual = GeoHashExtensions.decode(geohash)
		@Assert(expected[0], actual[0])
		@Assert(expected[1], actual[1])

		geohash = GeoHashExtensions.encode(51.4797, -0.0124)
		expected[0] = 51.47970006801188
		expected[1] = -0.01240001991391182
		actual = GeoHashExtensions.decode(geohash)
		@Assert(expected[0], actual[0])
		@Assert(expected[1], actual[1])
	}
```
##### 3.2.3.2 用 DistanceCalculator.precision_convert 方法来验证四舍五入后的坐标是否满足一定的精度条件
```cangjie
@TestCase
	func testDecodeAndRound()
	{
		var actual:Array<Float64>
		var geohash:String
        var expected = ArrayList<Float64>()

		geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)
		expected.append(53.552639)
		expected.append(10.006710)
		actual = GeoHashExtensions.decodeAndRound(geohash)
        
		var judge1:Bool=DistanceCalculator.precision_convert(expected[0], actual[0],"PRECISION")
		var judge2:Bool=DistanceCalculator.precision_convert(expected[1], actual[1],"PRECISION")

		@Assert(true, judge1)
		@Assert(true, judge2)

		geohash = GeoHashExtensions.encode(30.0, -90.0)
		expected[0] = 29.999999
		expected[1] = -90.0
		actual = GeoHashExtensions.decodeAndRound(geohash)

		judge1=DistanceCalculator.precision_convert(expected[0], actual[0],"PRECISION")
		judge2=DistanceCalculator.precision_convert(expected[1], actual[1],"PRECISION")

		@Assert(true, judge1)
		@Assert(true, judge2)

		geohash = GeoHashExtensions.encode(51.4797, -0.0124)
		expected[0] = 51.4797
		expected[1] = -0.0124
		actual = GeoHashExtensions.decodeAndRound(geohash)
        
		judge1=DistanceCalculator.precision_convert(expected[0], actual[0],"PRECISION")
		judge2=DistanceCalculator.precision_convert(expected[1], actual[1],"PRECISION")

		@Assert(true, judge1)
		@Assert(true, judge2)
	}
```
##### 3.2.3.3 验证方法对于无效输入（如空字符串）的鲁棒性
```cangjie
@TestCase
	func testDecodeWithEmptyValue()
	{
		@ExpectThrows[IllegalArgumentException](GeoHashExtensions.decode(""))
	}
```
##### 3.2.3.4 通过几个已知的经纬度坐标，验证编码后的地理哈希字符串是否与预期值一致
```cangjie
	@TestCase
	func testEncode()
	{
		var expected:String
		var actual:String

		actual = GeoHashExtensions.encode(53.5526394, 10.0067103)
		expected = "u1x0esywtr81"
		@Assert(expected, actual)

		actual = GeoHashExtensions.encode(30.0, -90.0)
		expected = "9vrfxvrfxvrf"
		@Assert(expected, actual)

		actual = GeoHashExtensions.encode(51.4797, -0.0124)
		expected = "gcpuzewfzp9u"
		@Assert(expected, actual)
	}

```
##### 3.2.3.5 测试了多种组合情况，包括单独字符的相邻关系以及整个地理哈希字符串的相邻关系
```cangjie
	@TestCase
	func testGetAdjacentStringString()
	{
		var expected:String
		var actual:String
		var alterTeichwegGeohash:String
		var geohash:String
		var right:String
		var left:String

		alterTeichwegGeohash = "u1x0v54rmjwej"
		geohash = alterTeichwegGeohash

		expected = "h"
		actual = GeoHashExtensions.getAdjacent("u", Adjacent.TOP)
		@Assert(expected, actual)

		expected = "v"
		actual = GeoHashExtensions.getAdjacent("u", Adjacent.RIGHT)
		@Assert(expected, actual)

		expected = "s"
		actual = GeoHashExtensions.getAdjacent("u", Adjacent.BOTTOM)
		@Assert(expected, actual)

		expected = "g"
		actual = GeoHashExtensions.getAdjacent("u", Adjacent.LEFT)
		@Assert(expected, actual)

		expected = "dr"
		actual = GeoHashExtensions.getAdjacent("dq", Adjacent.TOP)
		@Assert(expected, actual)

		expected = "dw"
		actual = GeoHashExtensions.getAdjacent("dq", Adjacent.RIGHT)
		@Assert(expected, actual)

		expected = "u1x0v54rmjwem"
		actual = GeoHashExtensions.getAdjacent(geohash, "top")
		@Assert(expected, actual)

		expected = "u1x0v54rmjwdv"
		actual = GeoHashExtensions.getAdjacent(geohash, "bottom")
		@Assert(expected, actual)

		expected = "u1x0v54rmjwen"
		actual = GeoHashExtensions.getAdjacent(geohash, "right")
		right = actual
		@Assert(expected, actual)

		expected = "u1x0v54rmjweh"
		actual = GeoHashExtensions.getAdjacent(geohash, "left")
		left = actual
		@Assert(expected, actual)

		expected = "u1x0v54rmjwek"
		actual = GeoHashExtensions.getAdjacent(left, "top")
		@Assert(expected, actual)

		expected = "u1x0v54rmjweq"
		actual = GeoHashExtensions.getAdjacent(right, "top")
		@Assert(expected, actual)

		expected = "u1x0v54rmjwdy"
		actual = GeoHashExtensions.getAdjacent(right, "bottom")
		@Assert(expected, actual)

		expected = "u1x0v54rmjwdu"
		actual = GeoHashExtensions.getAdjacent(left, "bottom")
		@Assert(expected, actual)
	}

```
##### 3.2.3.6 测试了通过部分地理哈希字符串（如截取前7个字符）来获取相邻的地理哈希字符串
```cangjie
	@TestCase
	func testGetAdjacentStringStringArray()
	{
		var expected:String
		var actual:String
		var geohash:String
		var subGeohash:String

		geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)


		var geohash_arr:Array<Rune>=geohash.toRuneArray()
      
		var subGeohash_arr:Array<Rune>=geohash_arr[0..7]

		subGeohash=String(subGeohash_arr)


		expected = "u1x0etp"
		actual = GeoHashExtensions.getAdjacent(subGeohash, Adjacent.TOP, Adjacent.RIGHT)
		@Assert(expected, actual)

		expected = "u1x0etj"
		actual = GeoHashExtensions.getAdjacent(subGeohash, Adjacent.TOP, Adjacent.LEFT)
		@Assert(expected, actual)
		expected = "u1x0etq"
		actual = GeoHashExtensions.getAdjacent(subGeohash, Adjacent.TOP, Adjacent.TOP)
		@Assert(expected, actual)

		expected = "j"
		actual = GeoHashExtensions.getAdjacent("u", Adjacent.TOP, Adjacent.RIGHT)
		@Assert(expected, actual)

		expected = "t"
		actual = GeoHashExtensions.getAdjacent("u", Adjacent.BOTTOM, Adjacent.RIGHT)
		@Assert(expected, actual)

		expected = "e"
		actual = GeoHashExtensions.getAdjacent("u", Adjacent.BOTTOM, Adjacent.LEFT)
		@Assert(expected, actual)

		expected = "5"
		actual = GeoHashExtensions.getAdjacent("u", Adjacent.LEFT, Adjacent.TOP)
		@Assert(expected, actual)
	}
```
##### 3.2.3.7 验证方法对于无效输入（如空字符串作为方向）的鲁棒性
```cangjie
	@TestCase
	func testGetAdjacentStringStringDirectionEmptyValue()
	{
		@ExpectThrows[IllegalArgumentException](GeoHashExtensions.getAdjacent("u", ""))//抛出空值异常
	}
```
##### 3.2.3.8 验证方法对于无效输入（如空字符串作为方向）的鲁棒性
```cangjie
	@TestCase
	func testGetAdjacentStringStringGeohashEmptyValue()
	{
		@ExpectThrows[IllegalArgumentException](GeoHashExtensions.getAdjacent("", Adjacent.TOP))
	}
```
##### 3.2.3.9 使用一个具体的 GeoHash 字符串作为输入，并验证返回的列表是否与预期的列表匹配
```cangjie
	@TestCase
	func testGetAllAdjacentAreasList()
	{
		var expected:ArrayList<String>
		var actual:ArrayList<String>
		var geohash:String
		var subGeohash:String

		geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)

		var geohash_arr:Array<Rune>=geohash.toRuneArray()
    
		var subGeohash_arr:Array<Rune>=geohash_arr[0..7]
		subGeohash = String(subGeohash_arr)

		actual = GeoHashExtensions.getAllAdjacentAreasList(subGeohash)
		expected = ArrayList("u1x0esy", "u1x0etn", "u1x0etp", "u1x0esz", "u1x0esx",
			"u1x0esw", "u1x0est", "u1x0esv", "u1x0etj")

		var i:Int=0
		while(i<actual.size)
		{
			@Assert(expected.get(i), actual.get(i))
			i++
		}

	}
```
##### 3.2.3.10 验证了方法对于无效输入的鲁棒性
```cangjie
	@TestCase
	func testGetAllAdjacentAreasListWithEmptyValue()
	{
		@ExpectThrows[IllegalArgumentException](GeoHashExtensions.getAllAdjacentAreasList(""))
	}
```
##### 3.2.3.11 验证返回的映射中的键（方向）和值（GeoHash 字符串）是否与预期的映射匹配
```cangjie
	@TestCase
	func testGetAllAdjacentAreasMap()
	{
		var expected:HashMap<String, String>
		var actual:HashMap<String, String>
		var geohash:String
		var subGeohash:String

		geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)

		var geohash_arr:Array<Rune>=geohash.toRuneArray()
		var subGeohash_arr:Array<Rune>=geohash_arr[0..7]
		subGeohash = String(subGeohash_arr)

		actual = GeoHashExtensions.getAllAdjacentAreasMap(subGeohash)

		expected = HashMap(9)
		expected.put("center", "u1x0esy")
		expected.put("top", "u1x0etn")
		expected.put("bottom", "u1x0esw")
		expected.put("right", "u1x0esz")
		expected.put("left", "u1x0esv")
		expected.put("topleft", "u1x0etj")
		expected.put("topright", "u1x0etp")
		expected.put("bottomright", "u1x0esx")
		expected.put("bottomleft", "u1x0est")

		//遍历哈希表比较
		for ((k, v) in expected) {
			var value2 = actual.get(k)
			@Assert(value2,v)
    	} 
    } 

```
##### 3.2.3.12 验证方法对于无效输入的鲁棒性
```cangjie
	@TestCase
	func testGetAllAdjacentAreasMapWithEmptyValue()
	{
		@ExpectThrows[IllegalArgumentException](GeoHashExtensions.getAllAdjacentAreasMap(""))
	}
```
##### 3.2.3.13 测试 GeoHashExtensions.getFirstAndSecondRingRegion 方法是否能正确返回给定 GeoHash 的第一和第二环区域的表示
```cangjie
	@TestCase
	func testGetFirstAndSecondRingRegion()
	{
		var actual:FirstAndSecondRingRegion
		var expected:FirstAndSecondRingRegion
		var geohash:String

		geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)
		actual = GeoHashExtensions.getFirstAndSecondRingRegion(geohash)
	
		expected = FirstAndSecondRingRegion(geohash)
		var judge:Bool= actual.isEqual(expected) 
		@Assert(judge, true)
	}
```
##### 3.2.3.14 测试 GeoHashExtensions.getFirstRingRegion 方法是否能正确返回给定 GeoHash 的第一环区域的表示
```cangjie
	@TestCase
	func testGetFirstRingRegion()
	{
		var actual:FirstRingRegion 
		var expected:FirstRingRegion 
		var geohash:String

		geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)
		actual = GeoHashExtensions.getFirstRingRegion(geohash)
		expected = FirstRingRegion(geohash)
		var judge:Bool= actual.isEqual(expected)
		@Assert(judge, true)
	}
```
##### 3.2.3.15 测试 GeoHashExtensions.getLatitude 方法是否能从给定的 GeoHash 字符串中正确提取纬度值
```cangjie
	@TestCase
	func testGetLatitude()
	{
		var actual:Float64
		var expected:Float64
		var geohash:String

		geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)

		actual = GeoHashExtensions.getLatitude(geohash)
		expected = 53.552639
		@Assert(expected, actual)
	}

```
##### 3.2.3.16 测试 GeoHashExtensions.getLongitude 方法是否能从给定的 GeoHash 字符串中正确提取经度值
```cangjie
	@TestCase
	func testGetLongitude()
	{
		var actual:Float64
		var expected:Float64
		var geohash:String

		geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)

		actual = GeoHashExtensions.getLongitude(geohash)
		expected = 10.006710
		@Assert(expected, actual)
	}
```

#### 3.2.4 测试GeoHashPoint类

##### 3.2.4.1 GeoHashPoint 类的 compareTo 方法比较两个 GeoHashPoint 实例
```cangjie
    @TestCase
    func testCompareTo() {
        var expected: Bool
        var actual: Int64
        var geohash: String
        var o1: GeoHashPoint
        var o2: GeoHashPoint

        geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)

        o1 = GeoHashPoint(geohash)
        o2 = GeoHashPoint(geohash)
        actual = o1.compareTo(o2)
        expected = actual == 0
        @Assert(expected,true)
    }
```

##### 3.2.4.2 GeoHashPoint 类的 compareTo 方法在测试了两个 GeoHashPoint 对象的 toString() 方法的输出是否一致。
```cangjie
    @TestCase
    func verifyEqualsHashcodeAndToStringWithClass() {
        var o1: GeoHashPoint = GeoHashPoint(80.0, 70.1)
        var o2: GeoHashPoint = GeoHashPoint(80.0, 70.1)
        var expected = true
        var actual = o1.toString() == o2.toString()
        @Expect(expected,actual)
    }
```

##### 3.2.4.3 GeoHashPoint 类的 testGetLat方法测试了 GeoHashPoint 对象的 getLat() 方法是否返回正确的纬度值。
```cangjie
    @TestCase
    func testGetLat() {
        var actual: Decimal
        var expected: Decimal
        var model: GeoHashPoint
        model = GeoHashPoint(53.5526394, 10.0067103)
        actual = model.getLat()
        expected = Decimal(53.5526394)
        @Expect(expected, actual)
    }
```

##### 3.2.4.4 GeoHashPoint 类的 testGetLng方法测试了 GeoHashPoint 对象的 getLng() 方法是否返回正确的经度值。
```cangjie
    @TestCase
    func testGetLng() {
        var actual: Decimal
        var expected: Decimal
        var model: GeoHashPoint
        model = GeoHashPoint(53.5526394, 10.0067103)
        actual = model.getLng()
        expected = Decimal(10.0067103)
        @Expect(expected, actual)
    }
```

#### 3.2.5 测试PointTest类

##### 3.2.5.1 创建两个具有相同 GeoHash 编码的 GeoHashPoint 实例，并验证它们比较时返回 0（表示相等）。它创建另一个具有不同 GeoHash 编码的实例，并验证比较结果是否符合预期

```cangjie
	@TestCase
	func testCompareTo()
	{
		var expected:Bool
		
		var actual:Int64
		var geohash:String
		var o1:Point
		var o2:Point

		geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)

		o1 = GeoHashPoint(geohash)
		o2 = GeoHashPoint(geohash)
		actual = o1.compareTo(o2)
		expected = actual == 0
		@Assert(expected,true)
		actual = o1.compareTo(o1)
		expected = actual == 0
		@Assert(expected,true)

		geohash = GeoHashExtensions.encode(30.0, -90.0)
		o2 = GeoHashPoint(geohash)
		actual = o1.compareTo(o2)
		expected = 0 < actual
		@Assert(expected,true)

		actual = o2.compareTo(o1)
		expected = actual < 0
		@Assert(expected,true)
	}
```
##### 3.2.5.2 这两个测试方法期望在传入超出有效范围（如纬度 > 90 或 < -90，经度 > 180 或 < -180）的坐标时抛出 IllegalArgumentException。
```cangjie
	@TestCase
	func testConstructorsWithUnappropriatedLatitudeNumber()
	{
		@ExpectThrows[IllegalArgumentException](Point(153.5526394, 10.0067103))
        //弹出 Assert Failed: `(The given coordinates 153.552639 are out of range.)`即成功
	}
```
```cangjie
	@TestCase
	func testConstructorsWithUnappropriatedLongitudeNumber()
	{
        //弹出 Assert Failed: `(The given coordinates 190.006710  are out of range.)`即成功
		@ExpectThrows[IllegalArgumentException](Point(53.5526394, 190.0067103))
	}
```
##### 3.2.5.3 测试 setLatitude 方法的行为
```cangjie
	@TestCase
	func testSetLatitude()
	{
		var actual:Float64
		var expected:Float64
		var o1:Point
		o1 = GeoHashPoint(GeoHashExtensions.encode(53.5526394, 10.0067103))
		o1.setLatitude(52.0)
        println("o1.lat = ${o1.getLatitude()}")
		actual = o1.getLatitude()
		expected = 52.0
		@Assert(expected, actual)
	}
    
	@TestCase
	func testSetLatitudeUnappropriateLatitudeNumber()
	{
		var o1:Point = GeoHashPoint(GeoHashExtensions.encode(53.5526394, 10.0067103))
		@ExpectThrows[IllegalArgumentException](o1.setLatitude(100.0))
	}
```
##### 3.2.5.4 测试 setLongitude 方法
```cangjie
	@TestCase
	func testSetLongitude()
	{
		var actual:Float64
		var expected:Float64
		var geohash:String
		var o1:Point
		geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)

		o1 = GeoHashPoint(geohash)
		o1.setLongitude(9.8)
		actual = o1.getLongitude()
		expected = 9.8
		@Assert(expected, actual)
	}
	@TestCase
	func testSetLongitudeWithUnappropriatedNumber()
	{
		var geohash:String
		var o1:Point
		geohash = GeoHashExtensions.encode(53.5526394, 10.0067103)
		o1 = GeoHashPoint(geohash)
		@ExpectThrows[IllegalArgumentException](o1.setLongitude(190.0))
	}
```

#### 3.2.6 测试MeasuringUnit类

##### 3.2.6.1 testGetKILOMETERFactor方法测试目标：验证 getFactor 方法对于 KILOMETER 测量单位的返回值是否正确。

```cangjie
    @TestCase
    func testGetKILOMETERFactor() {
        var expected: Float64
        var actual: Float64
        actual = MeasuringUnit.getFactor(KILOMETER)
        expected = 1.609344
        @Assert(actual, expected)
    }
```
##### 3.2.6.2 testGetMETERFactor方法测试目标：验证 getFactor 方法对于 METER 测量单位的返回值是否正确。
```cangjie
    @TestCase
    func testGetMETERFactor() {
        var expected: Float64
        var actual: Float64
        actual = MeasuringUnit.getFactor(METER)
        expected = 1.609344 * 1000.0
        @Assert(actual, expected)
    }
```
##### 3.2.6.3 testGetMILEFactor方法测试目标：验证 getFactor 方法对于 MILE 测量单位的返回值是否正确。

```cangjie
    @TestCase
    func testGetMILEFactor() {
        var expected: Float64
        var actual: Float64
        actual = MeasuringUnit.getFactor(MILE)
        expected = 0.8684
        @Assert(actual, expected)
    }
}
```

#### 3.2.7 测试SectionComparatorTest类
##### 3.2.7.1 testCompare方法测试目标：验证 SectionComparator 对象的 sort 方法是否能够正确排序 Section 对象列表。

```cangjie
    @TestCase
    func testCompare() {
        // super.testCompare()
        var actual: ArrayList<Section>
        var expected: ArrayList<Section>
        actual = newActualList()
        expected = newExpectedUnsortedList()
        for (i in 0..actual.size) {
            @Expect(expected[i].getEnd(), actual[i].getEnd())
            @Expect(expected[i].getStart(), actual[i].getStart())
        }
        var sec: SectionComparator = SectionComparator()
        sec.sort(actual)
        expected = newExpectedSortedList()
        for (i in 0..actual.size) {
            @Expect(expected[i].getEnd(), actual[i].getEnd())
            @Expect(expected[i].getStart(), actual[i].getStart())
        }
    }
```
##### 3.2.7.2 testEqual方法测试目标：验证 SectionComparator 对象的 compare 方法是否能正确处理相等的 Section 对象。

```cangjie
    @TestCase
    func testEqual() {
        var sec: SectionComparator = SectionComparator()
        var o1 = newO1Equal()
        var o2 = newO2Equal()
        var actual = sec.compare(o1, o2)
        var expected = actual == 0
        @Expect(expected)
        o1 = newO1Equal()
        o2 = o1
        actual = sec.compare(o1, o2)
        expected = actual == 0
        @Expect(expected)
    }
```
##### 3.2.7.3 testGreaterThan方法测试目标：验证 SectionComparator 对象的 compare 方法是否能正确处理第一个对象大于第二个对象的情况。

```cangjie
    @TestCase
    func testGreaterThan() {
        var sec: SectionComparator = SectionComparator()
        var o1 = newO1GreaterThan()
        var o2 = newO2GreaterThan()
        var actual = sec.compare(o1, o2)

        var expected: Bool = actual > 0
        @Expect(expected)
    }
```
##### 3.2.7.4 testLessThan方法测试目标：验证 SectionComparator 对象的 compare 方法是否能正确处理第一个对象小于第二个对象的情况。

```cangjie
    @TestCase
    func testLessThan() {
        var sec: SectionComparator = SectionComparator()
        var o1 = newO1LessThan()
        var o2 = newO2LessThan()
        var actual = sec.compare(o1, o2)
        println("actual = ${actual}")
        var expected = actual < 0
        @Expect(expected)
    }
```
#### 3.2.8 测试SectionComparatorTest类
##### 3.2.8.1 testIsBetween方法测试 Section 类的 isBetweenSecond 方法，检查一个区间是否在另一个区间内。

```cangjie
    @TestCase
    func testIsBetween() {
        var expected: Bool
        var actual: Bool
        var section: Section
        var other: Section

        section = Section(23, 45)
        other = Section(22, 44)

        actual = section.isBetweenSecond(other)
        expected = false
        @Expect(expected, actual)

        section = Section(23, 45)
        other = Section(23, 45)

        actual = section.isBetweenSecond(other)
        expected = true
        @Expect(expected, actual)

        section = Section(23, 45)
        other = Section(24, 44)

        actual = section.isBetweenSecond(other)
        expected = true
        @Expect(expected, actual)

        section = Section(23, 45)
        other = Section(23, 46)

        actual = section.isBetweenSecond(other)
        expected = false
        @Expect(expected, actual)

        section = Section(23, 45)
        other = Section(24, 46)

        actual = section.isBetweenSecond(other)
        expected = false
        @Expect(expected, actual)
    }
```
##### 3.2.8.2 testIsBetweenIntIntIntBooleanBoolean方法测试静态方法 isBetweenFirst，验证给定的最小值、最大值、索引值及是否包含边界的组合，判断索引是否在区间内。

```cangjie
    @TestCase
    func testIsBetweenIntIntIntBooleanBoolean() {
        var expected: Bool
        var actual: Bool
        var min: Int
        var max: Int
        var index: Int
        let primitiveOne: Int = 1
        var includeMin: Bool
        var includeMax: Bool
        min = 0
        max = 10
        // first test case
        index = min
        includeMin = false
        includeMax = false
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        for (index in min + primitiveOne..max) {
            actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
            expected = true
            @Expect(actual, expected)
        }

        index = max
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)

        index = min - primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        index = max + primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)

        index = min
        includeMin = true
        includeMax = true
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = true
        @Expect(actual, expected)
        for (index in min + primitiveOne..max) {
            actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
            expected = true
            @Expect(actual, expected)
        }

        index = max
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = true
        @Expect(actual, expected)

        index = min - primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        index = max + primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)

        index = min
        includeMin = false
        includeMax = true
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        for (index in min + primitiveOne..max) {
            actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
            expected = true
            @Expect(actual, expected)
        }

        index = max
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = true
        @Expect(actual, expected)
        index = min - primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        index = max + primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)

        index = min
        includeMin = true
        includeMax = false
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = true
        @Expect(actual, expected)

        for (index in min + primitiveOne..max) {
            actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
            expected = true
            @Expect(actual, expected)
        }
        index = max
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        index = min - primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
        index = max + primitiveOne
        actual = Section.isBetweenFirst(min, max, index, includeMin, includeMax)
        expected = false
        @Expect(actual, expected)
    }
```
##### 3.2.8.3verifyEqualsHashcodeAndToStringWithClass方法测试 Section 对象的 compare 方法，验证两个相同的 Section 对象的比较结果是否为 0，确保 equals 和 hashCode 的一致性。

```cangjie
    @TestCase
    func verifyEqualsHashcodeAndToStringWithClass() {
        var section: Section
        var other: Section
        section = Section(22, 44)
        other = Section(22, 44)
        let sec: SectionComparator = SectionComparator()
        let actual = sec.compare(section, other)
        let expected: Int = 0
        @Expect(expected, actual)
    }
```
#### 3.2.9 测试LocationExtensionsTest类
##### 3.2.9.1 testSortByDistance：这个测试验证了 LocationExtensions.sortByDistance 方法的正确性。

```cangjie
    @TestCase
    func testSortByDistance() {
        var geohashes: ArrayList<Position> = ArrayList<Position>()
        geohashes.append(GeoHashPoint("u0vf2w1s5tsy"))
        geohashes.append(GeoHashPoint("u0t3z7cnznrx"))
        geohashes.append(GeoHashPoint("u0td0v9xnz28"))
        var startPoint: Position = GeoHashPoint("u11fyhzqhp3c")

        LocationExtensions.sortByDistance(startPoint, geohashes, METER)

        geohashes = ArrayList<Position>()
        geohashes.append(GeoHashPoint("u0z4")) // below Wuerzburg
        geohashes.append(GeoHashPoint("u1p1")) // right from Bad Hersfeld
        geohashes.append(GeoHashPoint("u28j")) // Ingolstadt
        geohashes.append(GeoHashPoint("u0zc4wp0k")) // Nurremberg at work
        startPoint = GeoHashPoint("u0ww") // Ludwigsburg

        LocationExtensions.sortByDistance(startPoint, geohashes, METER)
    }
```
##### 3.2.9.2 testSortByDistanceInMeters：这个测试验证了 LocationExtensions.sortByDistanceInMeters 方法的正确性。
```cangjie
   @TestCase
    func testSortByDistanceInMeters() {
        var actual: ArrayList<Position>
        var expected: ArrayList<Position>
        var geohashes: ArrayList<Position> = ArrayList<Position>()
        geohashes.append(GeoHashPoint("u0t3z7cnznrx"))
        geohashes.append(GeoHashPoint("u0td0v9xnz28"))
        geohashes.append(GeoHashPoint("u0vf2w1s5tsy"))
        var startPoint: Position = GeoHashPoint("u11fyhzqhp3c")
        actual = LocationExtensions.sortByDistanceInMeters(startPoint, geohashes)
        expected = ArrayList<Position>(GeoHashPoint("u0vf2w1s5tsy"), GeoHashPoint("u0td0v9xnz28"),
            GeoHashPoint("u0t3z7cnznrx"))
        let arr: ArrayList<Int> = ArrayList<Int>()
        var cur: Int = 0
        for (i in expected) {
            arr.append(cur)
            cur++
        }
        for (i in arr) {
            var judge: Bool = false
            if (expected[i].getLatitude() == actual[i].getLatitude() && expected[i].getLongitude() ==
                actual[i].getLongitude()) {
                judge = true
            }
            @Assert(judge,true)
        }

        geohashes = ArrayList<Position>()
        geohashes.append(GeoHashPoint("u0z4")) // below Wuerzburg
        geohashes.append(GeoHashPoint("u1p1")) // right from Bad Hersfeld
        geohashes.append(GeoHashPoint("u28j")) // Ingolstadt
        geohashes.append(GeoHashPoint("u0zc4wp0k")) // Nurremberg at work
        startPoint = GeoHashPoint("u0ww") // Ludwigsburg

        actual = LocationExtensions.sortByDistanceInMeters(startPoint, geohashes)

        expected = ArrayList<Position>(GeoHashPoint(49.658203125, 10.01953125),
            GeoHashPoint(49.42755460739136, 11.018106937408447), GeoHashPoint(48.779296875, 11.42578125),
            GeoHashPoint(50.888671875, 10.01953125))

        cur = 0
        for (i in expected) {
            arr.append(cur)
            cur++
        }
        for (i in arr) {
            var judge: Bool = false
            Exp.ExpectWithPrecision(expected[i].getLatitude(), actual[i].getLatitude(), 0.01)
            Exp.ExpectWithPrecision(expected[i].getLongitude(), actual[i].getLongitude(), 0.01)
        }
    }
```

## <img alt="" src="doc/readme_image/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 4 参与贡献

本项目由 [SIGCANGJIE / 仓颉兴趣组](https://gitcode.com/SIGCANGJIE) 实现并维护。技术支持和意见反馈请提Issue。

本项目是仓颉兴趣组 [一星级里程碑项目](https://gitcode.com/SIGCANGJIE/homepage/wiki/CompentencyModel.md)。

本项目基于 MIT License，欢迎给我们提交PR，欢迎参与任何形式的贡献。

本项目committer：[@chipichipi](https://gitcode.com/chipichipi)

This project is supervised by [@zhangyin-gitcode](https://gitcode.com/zhangyin_gitcode).
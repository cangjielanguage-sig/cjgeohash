<div align="center">
<h1>cjgeohash</h1>
</div>


<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.54.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-100.0%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/state-孵化-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/domain-HOS/Cloud-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="doc/readme-image/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 1 介绍

### 1.1 项目特性

1. 本项目是使用仓颉实现的一个简单的库，可以帮助仓颉开发人员使用GeoHash算法，以便基于自定义维度和经度创建地理代码，将空间划为多个形状。可以应用于从纬度和经度生成GeoHash代码或用GeoHash代码反向生成纬度和经度
2. 该库不依赖其他库
3. 因为库中包含的时间数据库的影响，本项目目前只适合在Linux系统或WSL系统上运行
4. 本项目迁移自(https://github.com/astrapi69/jgeohash) 

### 1.2 项目已知问题
1. testEqualsHashcodeAndToString()测试函数没有严格按照原始项目实现。目前相关类没有实现Hashable接口，暂不支持计算hashcode。
2. testWithBeanTester()测试函数因为目前没有Bean类暂未实现。
3. LookupService计划单列项目实现，与此相关的类暂未实现。


## <img alt="" src="doc/readme-image/readme-icon-framework.png" style="display: inline-block;" width=3%/> 2 架构

### 2.1 项目结构

```shell
.
├── cjpm.toml
├── doc
│   └── readme-image
│       ├── readme-icon-compile.png
│       ├── readme-icon-contribute.png
│       ├── readme-icon-framework.png
│       └── readme-icon-introduction.png
├── LICENSE
├── README.md
└── src
    ├── api
    │   └── position.cj
    ├── distance
    │   ├── distance_calculator.cj
    │   ├── distance_point.cj
    │   └── measuring_unit.cj
    ├── location.cj
    ├── location_extensions.cj
    ├── model
    │   ├── section.cj
    │   ├── section_comparator.cj
    │   └── sectionizer.cj
    ├── test
    │   ├── distance
    │   │   ├── distance_calculator_test.cj
    │   │   ├── distance_point_test.cj
    │   │   ├── enums
    │   │   │   ├── alignment.cj
    │   │   │   ├── cell_size.cj
    │   │   │   └── cs.cj
    │   │   └── measuring_unit_test.cj
    │   ├── first_and_second_ring_region_test.cj
    │   ├── first_ring_region_test.cj
    │   ├── geohash_extensions_test.cj
    │   ├── geohash_point_test.cj
    │   ├── location_extensions_test.cj
    │   ├── model
    │   │   ├── section_comparator_test.cj
    │   │   └── section_test.cj
    │   ├── point_test.cj
    │   └── util
    │       └── expect.cj
    └── util
        ├── adjacent.cj
        ├── borders.cj
        ├── first_and_second_ring_region.cj
        ├── first_ring_region.cj
        ├── geohash_extensions.cj
        ├── geohash_point.cj
        ├── neighbors.cj
        └── point.cj
```

### 2.2 关键接口说明

| 名称  | 用途 | 
| --- | --- |
|DistanceCalculator类 |主要功能是计算两点之间的距离。它提供了几种不同的方法来根据给定的经纬度（或Geohash值）计算两点之间的距离，并允许用户指定测量单位。 |
|SectionComparator类 |主要功能是提供对Section对象的比较逻辑，并实现了一个对Section对象的降序排序方法 |
|Section类 |主要功能是能提供了多个方法来处理这些区间之间的关系，包括判断一个点是否在区间内、判断两个区间是否相邻、是否重叠以及合并两个相邻或重叠的区间。 |
|Sectionizer类 |主要功能是合并一组重叠或相邻的Section对象并返回合并后的结果列表。 |
|GeoHashExtensions 类 |主要功能是将 GeoHash 字符串解码成经纬度值并可以对解码结果进行四舍五入操作、将给定的经纬度转换为 GeoHash 字符串、给定一个 GeoHash 字符串和方向计算与该 GeoHash 相邻的 GeoHash、获取指定 GeoHash 的所有相邻区域、计算指定 GeoHash 周围一环或两环区域的 GeoHash 值，形成环绕中心区域的多个相邻区块和获取 25 个相邻的高精度 GeoHash 区域，形成一个 5x5 的区域网格。 |
|LocationExtensions 类 |主要功能是计算每个位置之间的距离，根据起始点与其他地理位置点之间的距离对地理位置点进行排序 |

## <img alt="" src="doc/readme-image/readme-icon-compile.png" style="display: inline-block;" width=3%/> 3 使用说明

### 3.1 编译构建（Win/Linux/Mac）

```shell
cjpm build
```

### 3.2 功能示例

#### 3.2.1 测试DistanceCalculator类

##### 3.2.1.1给出GeoHash值、坐标和三种长度单位计算球面距离和估算球面距离
##### 展示估算
```cangjie
    @TestCase
    func testDistanceBetweenPointsPositionPositionMeasuringUnit() {
        let actual: Float64
        let expected: Float64

        let alterTeichwegGeohash: String = "u1x0v54rmjwej"
        let coordinates: Array<Float64> = GeoHashExtensions.decodeAndRound(alterTeichwegGeohash)
        let alterTeichweg: Position = Point(coordinates[0], coordinates[1])
        let ludwigsburg: Position = GeoHashPoint(48.889380, 9.190459)

        actual = DistanceCalculator.distanceBetweenPoints(ludwigsburg, alterTeichweg, KILOMETER)
        expected = 525.875517661088
        @Expect(expected, actual)
    }
```
##### 展示三种长度单位选择
```cangjie
@TestCase
    func testDistanceBetweenPoints() {
        var actual:Float64
		var expected:Float64

		let alterTeichwegGeohash:String = "u1x0v54rmjwej"
        let a:Array<Rune>=alterTeichwegGeohash.toRuneArray()
        let subGeohash_pre:Rune=a[0]
		let subGeohash:String = subGeohash_pre.toString()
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

#### 3.2.2 测试GeoHashExtensions类

##### 3.2.2.1 通过输入已知的地理哈希字符串获取解码后的经纬度坐标，并可以对解码结果进行四舍五入操作
##### 展示解码
```cangjie
@TestCase
	func testDecode()
	{
		var actual:Array<Float64>
		var geohash:String
        var expected = ArrayList<Float64>()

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
##### 展示估算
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
##### 3.2.2.2 给定一个 GeoHash 字符串和方向（方向可以输入一个或多个）计算与该 GeoHash 相邻的 GeoHash值或 HashMap值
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
##### 展示 ArrayList返回类型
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
##### 展示 HashMap返回类型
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
##### 3.2.2.3 给定一个 GeoHash 字符串能返回给定 GeoHash 的第一环和第二环数据的对象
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
##### 3.2.2.4 给定一个 GeoHash 字符串能返回包含 GeoHash 的第一环数据的对象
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


#### 3.2.3 测试SectionComparator类
##### 3.2.3.1 能够对一组Section对象以compare 方法为基准降序排列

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
##### 3.2.3.2 compare方法能够完成对两个Section对象的比较
##### 相等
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
##### 大于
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
##### 小于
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
#### 3.2.4 测试Section类

##### 3.2.4.1 能判断一个区间是否在另一个区间内。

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
##### 3.2.4.2 通过给定的最小值、最大值、索引值及是否包含边界的组合，判断索引是否在区间内。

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
#### 3.2.5 测试LocationExtensions类
##### 3.2.5.1 输入起始点地理和其他点的Position对象，根据起始点与其他地理位置点之间的距离对地理位置点进行升序排列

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

## <img alt="" src="doc/readme-image/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 4 参与贡献

本项目由 [SIGCANGJIE / 仓颉兴趣组](https://gitcode.com/SIGCANGJIE) 实现并维护。技术支持和意见反馈请提Issue。

本项目是仓颉兴趣组 [一星级里程碑项目](https://gitcode.com/SIGCANGJIE/homepage/wiki/CompentencyModel.md)。

本项目基于 MIT License，欢迎给我们提交PR，欢迎参与任何形式的贡献。

本项目committer：[@chipichipi](https://gitcode.com/chipichipi)

This project is supervised by [@zhangyin-gitcode](https://gitcode.com/zhangyin_gitcode).
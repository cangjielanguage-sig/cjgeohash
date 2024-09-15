<div align="center">
<img alt="" src="doc/readme_image/SimpleIoc.png" width="20%" />
<h1>cjgeohash</h1>
</div>


<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.0.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.54.3-brightgreen" style="display: inline-block;" />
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



### 1.2 项目发现

1. 浮点数在复杂计算后的精确度问题
![1725522239417.png](https://raw.gitcode.com/chipichipi/cjgeohash/attachment/uploads/856a8a9e-48a2-44a1-aa19-8fbfa302e0e3/1725522239417.png '1725522239417.png')
以上为测试代码
![微信图片编辑_20240901163107.jpg](https://raw.gitcode.com/chipichipi/cjgeohash/attachment/uploads/4351a064-8156-44e6-aaa2-04957208df51/微信图片编辑_20240901163107.jpg '微信图片编辑_20240901163107.jpg')（标红处的下一个数字开始与正确结果（Java代码的运算结果）产生误差）
根据以上代码和测试结果，可以发现Float64类型的对象在复杂计算后精确度位最低有七位有效数字，于是作者在计算误差时设置最大可容忍的精确度为六位以降低误差干扰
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
        └── distance_point.cj
	└── test					# 测试代码
    	└── distance
        |	├──distance_calculator_test.cj
        |   └──distance_point_test.cj
        ├── geohash_extensions_test.cj
        ├── geohash_point_test.cj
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
```

### 2.2 接口说明

| 名称  | 用途 | 
| --- | --- |
| `public static func precision_convert(x:Float64,y:Float64,measuringUnit:String):Bool`  | 根据measuringUnit所代表的类型对x,y之间的误差进行不同精度的测量评估来确定是否误差在合理范围内 |
| `public static func my_atan2(y:Float64, x:Float64):Float64`  | 这是模仿Java语言的atan2函数所创造的函数 |
| `public static func degrees_to_radians(degrees:Float64):Float64`  | 这是模仿Java语言的toRadians函数所创造的函数  |
| `public static func distance(startLatitude:Float64,startLongitude:Float64,endLatitude:Float64,endLongitude:Float64,measuringUnit:String):Float64`  | 输入两个坐标的经纬度和测量单位生成两个坐标的球面距离 |
| `public static func distanceBetweenPoints(start:Position,end:Position,measuringUnit:String):Float64`  | 输入两个Position类对象和测量单位生成两个对象的球面距离  |
| `public static func distanceBetweenPoints(startGeohashValue:String,endGeohashValue:String, measuringUnit:String):Float64`  | 输入两个地理哈希值和测量单位生成两个映射位置的球面距离  |
| `public init(distance:Float64, point:Position)`  | 输入距离和Position对象对DistancePoint对象初始化  |
| `public init( point:Position,distance:Float64)`  | 输入距离和Position对象对DistancePoint对象初始化  |
| `public func compareTo(o:DistancePoint):Int`  | 通过比较与另一个DistancePoint对象的距离远近来生成不同返回值  |
| `public init(latitude:Float64,longitude:Float64)`  | Position对象初始化  |
| `public open func getLatitude():Float64`  | 获取Position对象纬度  |
| `public open func getLongitude():Float64`  | 获取Position对象经度  |
| `public open func setLatitude(latitude:Float64):Unit`  | 设置Position对象纬度  |
| `public open func setLongitude(longitude:Float64):Unit`  | 设置Position对象经度  |
| `public static func border_put(direction:String):HashMap<String, String>`  | 用于确定给定地理哈希编码的相邻边界 |
| `public static func neighbor_put(direction: String): HashMap<String, String>`  | 用于确定给定地理哈希编码的相邻位置 |
| `public init(geohash:String)`  | 用于获取指定类型FirstAndSecondRingRegion的所有相邻方向的位置 |
| `public func isEqual(expected:FirstAndSecondRingRegion):Bool`  | 用于比较两个类的对象是否相等 |
| `public static func decode(geohash:String):Array<Float64>`  | 用于将给定的 GeoHash 字符串解码成经纬度 |
| `public static func decodeAndRound(geohash:String):Array<Float64>`  | 将给定的 GeoHash 字符串解码成经纬度，并根据解码过程中得到的经纬度误差来对这些经纬度值进行四舍五入到适当的精度 |
| ` public static func encode(latitude:Float64, longitude:Float64):String`  | 实现了一个GeoHash编码器的核心逻辑，用于将给定的经纬度（latitude 和 longitude）转换为一个GeoHash字符串 |
| `public static func getAdjacent(geohash:String, direction:String):String`  |根据给定的GeoHash和一个方向,计算出相邻GeoHash的编码  |
| `public static func getAdjacent(geohash:String, directions:Array<String>):String`  | 将包含根据 directions 数组中所有方向连续计算得到的最终 GeoHash 编码 |
| `public static func getAllAdjacentAreasList(geohash:String):ArrayList<String>`  | 用于获取所有方向的GeoHash编码 |
| `public static func getAllAdjacentAreasMap(geohash:String):HashMap<String, String>`  | 计算并返回一个包含该 GeoHash 及其所有相邻 GeoHash 的哈希映射 |
| `public static func getFirstAndSecondRingRegion(geohash:String):FirstAndSecondRingRegion`  | 用于获取GeoHash 哈希映射的第一环和第二环的相邻 GeoHash |
| `public static func getFirstRingRegion(geohash:String):FirstRingRegion`  | 用于获取GeoHash 哈希映射的第一环的GeoHash |
| `public static func getLatitude(geohash:String):Float64`  | 用于获取GeoHash 哈希映射的纬度 |
| `public static func getLongitude(geohash:String):Float64`  | 用于获取GeoHash 哈希映射的经度 |
| `private static func getPrecision(x:Float64, precision:Float64):Float64`  | 用于获取浮点数x的精确度范围内的结果 |
| `public func getGeohash():String`  | 用于获取当前点的 Geohash 编码 |
| `public func compareTo(other:Point):Int`  | 比较两个Point对象，返回一个整数，表示调用对象（this）与参数对象（other）之间的相对位置关系 |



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

##### 3.2.4.1 GeoHashPoint 类的 compareTo 方法在比较两个 GeoHashPoint 实例时
```cangjie
main() {
		var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.register<TestClass1>(constructorInfo)
        SimpleIoc.default.getInstance<TestClass1>()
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


## <img alt="" src="doc/readme_image/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 4 参与贡献

本项目由 [SIGCANGJIE / 仓颉兴趣组](https://gitcode.com/SIGCANGJIE) 实现并维护。技术支持和意见反馈请提Issue。

本项目是仓颉兴趣组 [一星级里程碑项目](https://gitcode.com/SIGCANGJIE/homepage/wiki/CompentencyModel.md)。

本项目基于 MIT License，欢迎给我们提交PR，欢迎参与任何形式的贡献。

本项目committer：[@chipichipi](https://gitcode.com/chipichipi)

This project is supervised by [@zhangyin-gitcode](https://gitcode.com/zhangyin_gitcode).


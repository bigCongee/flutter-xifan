import 'dart:math';

import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 80,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF36CFC6), // #36CFC6
                  Color(0xFFE7FAFF), // #E7FAFF
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          title: Container(
            padding: EdgeInsets.only(left: 16, right: 16, top: 10),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          // 可以添加 backgroundImage 属性设置头像图片
                        ),
                        SizedBox(width: 8),
                        Text('用户名', style: TextStyle(fontSize: 18)),
                        IconButton(
                          icon: Icon(Icons.arrow_drop_down),
                          onPressed: () {},
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        IconButton(icon: Icon(Icons.search), onPressed: () {}),
                        Badge(
                          label: Text('5'),
                          backgroundColor: Colors.red,
                          textColor: Colors.white,
                          smallSize: 6,
                          largeSize: 16,
                          child: IconButton(
                            icon: Icon(Icons.notifications),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          bottom: TabBar(
            padding: EdgeInsets.only(left: 16, right: 16, bottom: 10),
            tabAlignment: TabAlignment.start,
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            labelStyle: TextStyle(fontSize: 18),
            unselectedLabelColor: Color.fromRGBO(0, 0, 0, 0.4),
            tabs: const [
              Tab(text: '身体'),
              Tab(text: '饮食'),
              Tab(text: '运动'),
            ],
            isScrollable: true,
            indicator: UnderlineTabIndicator(
              borderSide: BorderSide(color: Colors.white, width: 1.5),
            ),
          ),
        ),
        body: Container(
          color: Color.fromRGBO(253, 253, 253, 1),
          padding: EdgeInsets.only(top: 5, left: 16, right: 16, bottom: 16),
          child: TabBarView(children: [buildBody(), buildFood(), buildSport()]),
        ),
      ),
    );
  }
}

class buildBody extends StatefulWidget {
  const buildBody({super.key});

  @override
  State<buildBody> createState() => _buildBodyState();
}

// 假数据模型
class HealthData {
  final String title;
  final String value;
  final String? change;
  final String status;
  final Color statusColor;

  HealthData({
    required this.title,
    required this.value,
    this.change,
    required this.status,
    required this.statusColor,
  });
}

// 创建假数据列表
final List<HealthData> healthDataList = [
  HealthData(
    title: '体重',
    value: '65kg',
    // change: '↓0.05',
    status: '偏低',
    statusColor: Colors.orange,
  ),
  HealthData(
    title: '体脂率',
    value: '65%',
    change: '↓0.05',
    status: '偏高',
    statusColor: Colors.red,
  ),
  HealthData(
    title: 'BMI',
    value: '20.3',
    // change: '↓0.05',
    status: '标准',
    statusColor: Colors.green,
  ),
  HealthData(
    title: 'BMI',
    value: '20.3',
    // change: '↓0.05',
    status: '标准',
    statusColor: Colors.green,
  ),
  HealthData(
    title: 'BMI',
    value: '20.3',
    // change: '↓0.05',
    status: '标准',
    statusColor: Colors.green,
  ),
];

class _buildBodyState extends State<buildBody> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Container(
          height: 334,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(
              image: AssetImage('lib/assets/body-def.png'), // 网络图片
              fit: BoxFit.contain,
              alignment: Alignment.center,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 16,
                left: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '体重',
                      style: TextStyle(color: Color(0xFF4C5980), fontSize: 12),
                    ),
                    SizedBox(height: 5),
                    Text(
                      '--Kg',
                      style: TextStyle(color: Color(0xFF26CAB1), fontSize: 24),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 40,
                right: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'BMI',
                      style: TextStyle(color: Color(0xFF4C5980), fontSize: 12),
                    ),
                    SizedBox(height: 5),
                    Text(
                      '--',
                      style: TextStyle(color: Color(0xFF26CAB1), fontSize: 24),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 20,
                left: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '体脂率',
                      style: TextStyle(color: Color(0xFF4C5980), fontSize: 12),
                    ),
                    SizedBox(height: 5),
                    Text(
                      '--%',
                      style: TextStyle(color: Color(0xFF26CAB1), fontSize: 24),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 5,
                left: 0,
                right: 0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      '数据时间: 2023-07-01 10:00:00',
                      style: TextStyle(
                        color: Color.fromARGB(255, 182, 182, 182),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Column(
                  children: [
                    Transform.rotate(
                      angle: -pi / 8,
                      child: Container(
                        width: 90,
                        height: 90,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // 外层边框
                            Container(
                              width: 75,
                              height: 75,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Color(0xFF26CAB1),
                                  width: 2,
                                ),
                              ),
                            ),
                            // 内层边框
                            Container(
                              width: 65,
                              height: 65,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Color(0xFF26CAB1).withOpacity(0.5),
                                  width: 2,
                                ),
                              ),
                            ),
                            // 内容区域
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      '整体评分',
                                      style: TextStyle(
                                        color: Color(0xFF26CAB1),
                                        fontSize: 12,
                                      ),
                                    ),
                                    Container(
                                      height: 1,
                                      width: 40,
                                      color: Color(0xFF26CAB1),
                                      margin: EdgeInsets.symmetric(vertical: 2),
                                    ),
                                    Text(
                                      '85',
                                      style: TextStyle(
                                        color: Color(0xFF26CAB1),
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      '查看报告',
                      style: TextStyle(color: Color(0xFF26CAB1), fontSize: 12),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 40,
                right: 20,
                child: WeightStatusLegend(
                  labels: ['偏瘦', '正常', '偏胖', '超胖'],
                  selectedIndex: 0,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          child: FilledButton(
            onPressed: () {},
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all<Color>(
                Colors.transparent,
              ),
              foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              ),
              padding: MaterialStateProperty.all<EdgeInsetsGeometry>(
                EdgeInsets.zero,
              ),
            ),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF49E3CB), Color(0xFF96E5FF)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.monitor_weight, color: Colors.white, size: 18),
                  SizedBox(width: 5),
                  Text(
                    '开始测量',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '成长分析',
              style: TextStyle(color: Color(0xFF4C5980), fontSize: 12),
            ),
            TextButton(onPressed: () {}, child: Text('展开')),
          ],
        ),

        // 使用GridView实现图片效果
        GridView.count(
          crossAxisCount: 3, // 每行3个
          crossAxisSpacing: 20, // 横向间距
          mainAxisSpacing: 20, // 纵向间距
          shrinkWrap: true, // 适配ListView
          physics: NeverScrollableScrollPhysics(), // 禁止GridView自身滚动
          children: healthDataList.map((data) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 状态标签
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      data.status,
                      style: TextStyle(
                        fontSize: 12,
                        color: data.statusColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // 数值显示
                  Text(
                    data.value,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  // 变化趋势
                  if (data.change != null && data.change!.isNotEmpty)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          data.change!.startsWith('↓')
                              ? Icons.arrow_downward
                              : Icons.arrow_upward,
                          size: 12,
                          color: data.change!.startsWith('↓')
                              ? Colors.green
                              : Colors.red,
                        ),
                        SizedBox(width: 4),
                        Text(
                          data.change!,
                          style: TextStyle(
                            fontSize: 12,
                            color: data.change!.startsWith('↓')
                                ? Colors.green
                                : Colors.red,
                          ),
                        ),
                      ],
                    ),

                  // 标题
                  Text(
                    data.title,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class WeightStatusLegend extends StatelessWidget {
  static const List<double> _alignments = [-0.9, -0.3, 0.3, 0.9];

  const WeightStatusLegend({
    super.key,
    required this.labels,
    required this.selectedIndex,
  }) : assert(labels.length == 4);

  final List<String> labels;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    final safeIndex = selectedIndex.clamp(0, labels.length - 1).toInt();
    final arrowAlignment = Alignment(0, _alignments[safeIndex]);
    const gradientHeight = 100.0;
    final List<Color> gradientColors = [
      Color(0xFF29EBB0),
      Color(0xFF7CEEAF),
      Color(0xFF7CEEAF),
      Color(0xFFF8F16A),
      Color(0xFFF5A649),
      Color(0xFFF5A649),
      Color(0xFFED5C4F),
      Color(0xFFE73B47),
    ];
    List<Widget> gradientBlocks = [];

    for (int i = 0; i < gradientColors.length / 2; i++) {
      if (i > 0) {
        gradientBlocks.add(SizedBox(height: 5)); // 间隔
      }

      gradientBlocks.add(
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [gradientColors[i], gradientColors[i * 2 + 1]],
                stops: [0, 1],
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 18,
          height: gradientHeight,
          child: Align(
            alignment: arrowAlignment,
            child: const Icon(Icons.play_arrow, size: 18, color: Colors.black),
          ),
        ),
        const SizedBox(width: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
            width: 10,
            height: gradientHeight,
            child: Column(children: gradientBlocks),
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          height: gradientHeight,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List<Widget>.generate(labels.length, (index) {
              return Text(
                labels[index],
                style: TextStyle(
                  color: const Color.fromARGB(255, 167, 153, 152),
                  fontSize: 12,
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}

class buildFood extends StatefulWidget {
  const buildFood({super.key});

  @override
  State<buildFood> createState() => _buildFoodState();
}

class _buildFoodState extends State<buildFood> {
  @override
  Widget build(BuildContext context) {
    return Container(child: Center(child: Text('饮食')));
  }
}

class buildSport extends StatefulWidget {
  const buildSport({super.key});

  @override
  State<buildSport> createState() => _buildSportState();
}

class _buildSportState extends State<buildSport> {
  @override
  Widget build(BuildContext context) {
    return Container(child: Center(child: Text('运动')));
  }
}

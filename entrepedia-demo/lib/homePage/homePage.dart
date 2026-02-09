import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';
import 'homePageServices.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late int index;
  late TabController _yearTabController;
  late TabController _costTabController;

  @override
  void initState() {
    super.initState();
    _yearTabController =
        TabController(length: yearTableList.length, vsync: this);
    _costTabController = TabController(length: 2, vsync: this);
    index = 0;
  }

  @override
  void dispose() {
    _yearTabController.dispose();
    _costTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(60),
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 24,
                  spreadRadius: 10,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: AppBar(
              actions: [
                Icon(Icons.settings),
                Padding(padding: EdgeInsets.only(right: 15))
              ],
              elevation: 0,
              surfaceTintColor: Colors.white,
              foregroundColor: Colors.black,
              title: Image.asset(
                '/logo.png',
                fit: BoxFit.contain,
                height: 50,
              ),
              toolbarHeight: 60,
              backgroundColor: const Color.fromARGB(255, 255, 255, 255),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 24,
                      spreadRadius: 10,
                      offset: Offset(0, 3),
                    ),
                  ],
                  color: Color.fromARGB(255, 0, 168, 219),
                ),
                height: 70,
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 10,
                    ),
                    Icon(
                      Icons.arrow_back_sharp,
                      color: Colors.white,
                      size: 20,
                    ),
                    SizedBox(width: 6),
                    Text("Questions",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        )),
                    Spacer(),
                    TextButton(
                      style: ButtonStyle(
                        minimumSize: MaterialStateProperty.all(Size(150, 40)),
                        padding: MaterialStateProperty.all(EdgeInsets.symmetric(
                            horizontal: 10)),
                        shadowColor: MaterialStateProperty.all(
                            const Color.fromARGB(30, 0, 0, 0)),
                        shape:
                            MaterialStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        backgroundColor: MaterialStateProperty.all(
                            const Color.fromARGB(76, 0, 0, 0)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min, // Prevents extra space
                        children: [
                          Text(
                            "Show Report",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(
                            Icons.open_in_new,
                            color: Colors.white,
                            size: 16,
                          ),
                        ],
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/showReport');
                      },
                    ),
                    SizedBox(
                      width: 10,
                    ),
                  ],
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Stack(
                  children: [
                    Container(
                      height: 250,
                      width: double.infinity,
                      color: Color.fromARGB(255, 0, 168, 219),
                      // padding: EdgeInsets.only(top: 18, left: 15),
                    ),
                    SingleChildScrollView(
                      child: Center(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            // double containerWidth = constraints.maxWidth * 0.8;
                            // double secondContainerWidth =
                            //     constraints.maxWidth * 0.9;

                            return Column(
                              children: [
                                Container(
                                  margin: EdgeInsets.only(top: 20),
                                  height: 150,
                                  width: MediaQuery.of(context).size.width < 600
                                      ? MediaQuery.of(context).size.width - 20
                                      : MediaQuery.of(context).size.width *
                                          0.8,
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.25),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(12)),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                          height: 60,
                                          child: Column(
                                            children: [
                                              Container(
                                                alignment:
                                                    Alignment.bottomCenter,
                                                height: 45,
                                                child: Text(
                                                  "Trendzzy Services",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 16,
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                height: 15,
                                                alignment: Alignment.topCenter,
                                                child: Center(
                                                  child: Text(
                                                    DateFormat('EEE, MMM d, y')
                                                        .format(DateTime
                                                            .now()), // Format date
                                                    style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 10),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          )),
                                      Container(
                                        height: 90,
                                        padding: EdgeInsets.only(top: 5),
                                        alignment: Alignment.topCenter,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                ElevatedButton(
                                                  style: ButtonStyle(
                                                    minimumSize:
                                                        MaterialStateProperty
                                                            .all(Size(60, 60)),
                                                    padding:
                                                        MaterialStateProperty
                                                            .all(EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        10)),
                                                    shadowColor:
                                                        MaterialStateProperty
                                                            .all(const Color
                                                                .fromARGB(
                                                                30, 0, 0, 0)),
                                                    shape: MaterialStateProperty
                                                        .all<
                                                            RoundedRectangleBorder>(
                                                      RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(16),
                                                      ),
                                                    ),
                                                    backgroundColor:
                                                        MaterialStateProperty
                                                            .all(const Color
                                                                .fromARGB(255,
                                                                255, 255, 255)),
                                                  ),
                                                  onPressed: () {
                                                    Navigator.pushNamed(
                                                        context, '/review');
                                                  },
                                                  child: Icon(Icons.edit,
                                                      color: Colors.black),
                                                ),
                                                SizedBox(height: 5),
                                                Text(
                                                  "Review Your Startup",
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 9),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                ElevatedButton(
                                                  style: ButtonStyle(
                                                    minimumSize:
                                                        MaterialStateProperty
                                                            .all(Size(60, 60)),
                                                    padding:
                                                        MaterialStateProperty
                                                            .all(EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        10)),
                                                    shadowColor:
                                                        MaterialStateProperty
                                                            .all(const Color
                                                                .fromARGB(
                                                                30, 0, 0, 0)),
                                                    shape: MaterialStateProperty
                                                        .all<
                                                            RoundedRectangleBorder>(
                                                      RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(16),
                                                      ),
                                                    ),
                                                    backgroundColor:
                                                        MaterialStateProperty
                                                            .all(const Color
                                                                .fromARGB(255,
                                                                255, 255, 255)),
                                                  ),
                                                  onPressed: () {
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Text(
                                                    '0',
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 16),
                                                  ),
                                                ),
                                                SizedBox(height: 5),
                                                Text(
                                                  "Recommendations",
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 9),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                ElevatedButton(
                                                  style: ButtonStyle(
                                                    minimumSize:
                                                        MaterialStateProperty
                                                            .all(Size(60, 60)),
                                                    padding:
                                                        MaterialStateProperty
                                                            .all(EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        10)),
                                                    shadowColor:
                                                        MaterialStateProperty
                                                            .all(const Color
                                                                .fromARGB(
                                                                30, 0, 0, 0)),
                                                    shape: MaterialStateProperty
                                                        .all<
                                                            RoundedRectangleBorder>(
                                                      RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(16),
                                                      ),
                                                    ),
                                                    backgroundColor:
                                                        MaterialStateProperty
                                                            .all(const Color
                                                                .fromARGB(255,
                                                                255, 255, 255)),
                                                  ),
                                                  onPressed: () {
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Icon(Icons.share,
                                                      color: Colors.black),
                                                ),
                                                SizedBox(height: 5),
                                                Text(
                                                  "Share Your Startup",
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 9),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Container(
                                  margin: EdgeInsets.only(top: 20),
                                  height: 300,
                                  width: MediaQuery.of(context).size.width < 600
                                      ? MediaQuery.of(context).size.width - 20
                                      : MediaQuery.of(context).size.width * 0.9,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 24,
                                        spreadRadius: 10,
                                        offset: Offset(0, 3),
                                      ),
                                    ],
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(12)),
                                  ),
                                  child: Column(
                                    children: [
                                      SizedBox(height: 8),
                                      Text(
                                        "Annual Analysis",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 20),
                                          child: LineChart(
                                            LineChartData(
                                              gridData: FlGridData(show: false),
                                              titlesData: FlTitlesData(
                                                leftTitles: AxisTitles(
                                                    sideTitles: SideTitles(
                                                        showTitles: false)),
                                                topTitles: AxisTitles(
                                                    sideTitles: SideTitles(
                                                        showTitles: false)),
                                                rightTitles: AxisTitles(
                                                    sideTitles: SideTitles(
                                                        showTitles: false)),
                                                bottomTitles: AxisTitles(
                                                  sideTitles: SideTitles(
                                                    showTitles: false,
                                                  ),
                                                ),
                                              ),
                                              borderData:
                                                  FlBorderData(show: false),
                                              lineBarsData: [
                                                LineChartBarData(
                                                    spots: [
                                                      FlSpot(0, 0),
                                                      FlSpot(1, 1),
                                                      FlSpot(2, 1),
                                                      FlSpot(3, 2),
                                                    ],
                                                    isCurved: true,
                                                    color: Colors.blue,
                                                    barWidth: 3,
                                                    dotData:
                                                        FlDotData(show: true),
                                                    belowBarData: BarAreaData(
                                                      show: true,
                                                      color: Colors.blue
                                                          .withOpacity(0.3),
                                                    )),
                                                LineChartBarData(
                                                    spots: [
                                                      FlSpot(0, 0),
                                                      FlSpot(1, 1.5),
                                                      FlSpot(2, 2),
                                                      FlSpot(3, 3),
                                                    ],
                                                    isCurved: true,
                                                    color: Colors.green,
                                                    barWidth: 3,
                                                    dotData:
                                                        FlDotData(show: true),
                                                    belowBarData: BarAreaData(
                                                      show: true,
                                                      color: Colors.green
                                                          .withOpacity(0.3),
                                                    )),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 20, vertical: 5),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Row(
                                              children: [
                                                CircleAvatar(
                                                  radius: 5,
                                                  backgroundColor: Colors.blue,
                                                ),
                                                SizedBox(width: 5),
                                                Text("Cost",
                                                    style: TextStyle(
                                                        fontSize: 12)),
                                              ],
                                            ),
                                            SizedBox(width: 20),
                                            Row(
                                              children: [
                                                CircleAvatar(
                                                  radius: 5,
                                                  backgroundColor: Colors.green,
                                                ),
                                                SizedBox(width: 5),
                                                Text("Revenue",
                                                    style: TextStyle(
                                                        fontSize: 12)),
                                              ],
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 500),
                      alignment: Alignment.center,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 15),
                          Container(
                            height: 300,
                            width: MediaQuery.of(context).size.width < 600
                                ? MediaQuery.of(context).size.width - 20
                                : MediaQuery.of(context).size.width * 0.8,
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 0, 168, 219),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              children: [
                                SizedBox(height: 10),
                                Container(
                                  // padding: EdgeInsets.only(left: 15),
                                  // alignment: Alignment.centerLeft,
                                  height: 20,
                                  color: Colors.transparent,
                                  child: Text(
                                    "Yearly Total",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                TabBar(
                                  indicatorWeight: 1,
                                  indicatorSize: TabBarIndicatorSize.tab,
                                  controller: _yearTabController,
                                  labelColor: Colors.white,
                                  unselectedLabelColor: Colors.white54,
                                  indicatorColor: Colors.white,
                                  tabs: List<Tab>.generate(
                                      yearTableList.length,
                                      (index) =>
                                          Tab(text: "Year ${index + 1}")),
                                  onTap: (_) {
                                    setState(() {
                                      index = _;
                                    });
                                  },
                                ),
                                Expanded(
                                  child: TabBarView(
                                    controller: _yearTabController,
                                    children: List<Widget>.generate(
                                      yearTableList.length,
                                      (index) => _buildYearData(
                                          "Profit  :    ${yearTableList[index].profit.text}",
                                          "  Cost  :    ${yearTableList[index].cost.text}",
                                          "Revenue :    ${yearTableList[index].revenue.text}"),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 15),
                          Container(
                            height: MediaQuery.of(context).size.width < 794
                                ? 570
                                : 340,
                            width: MediaQuery.of(context).size.width < 600
                                ? MediaQuery.of(context).size.width - 20
                                : MediaQuery.of(context).size.width * 0.8,
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 0, 168, 219),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  // padding: EdgeInsets.only(left: 15),
                                  // alignment: Alignment.centerLeft,
                                  height: 20,
                                  color: Colors.transparent,
                                  child: Text(
                                    "Cost BreakUp",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                TabBar(
                                  dividerHeight: 1,
                                  indicatorSize: TabBarIndicatorSize.tab,
                                  controller: _costTabController,
                                  labelColor: Colors.white,
                                  unselectedLabelColor: Colors.white54,
                                  indicatorColor: Colors.white,
                                  tabs: [
                                    Tab(text: "Variable Cost"),
                                    Tab(text: "Fixed Cost"),
                                  ],
                                ),
                                Expanded(
                                  child: TabBarView(
                                      controller: _costTabController,
                                      children: [
                                        _buildCostGrid(context, [
                                          "Cost of service:   ₹${yearTableList[index].variableCost.costOfService.text}",
                                          "Marketing cost:   ₹${yearTableList[index].variableCost.marketingCost.text}",
                                          "Website Maintenance cost:   ₹${yearTableList[index].variableCost.websiteMaintenanceCost.text}",
                                          "Office Rent:   ₹${yearTableList[index].variableCost.officeRent.text}",
                                          "Salary of core team:   ₹${yearTableList[index].variableCost.salaryOfCoreTeam.text}",
                                          "Setup Maintenance cost:   ₹${yearTableList[index].variableCost.setupMaintenanceCost.text}"
                                        ]),
                                        _buildCostGrid(context, [
                                          "Cost of service:   ₹${yearTableList[index].fixedCost.costOfService.text}",
                                          "Marketing cost:   ₹${yearTableList[index].fixedCost.marketingCost.text}",
                                          "Website Maintenance cost:   ₹${yearTableList[index].fixedCost.websiteMaintenanceCost.text}",
                                          "Office Rent:   ₹${yearTableList[index].fixedCost.officeRent.text}",
                                          "Salary of core team:   ₹${yearTableList[index].fixedCost.salaryOfCoreTeam.text}",
                                          "Setup Maintenance cost:   ₹${yearTableList[index].fixedCost.setupMaintenanceCost.text}"
                                        ])
                                      ]),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 15),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}

Widget _buildYearData(String profit, String cost, String revenue) {
  return Column(
    children: [
      SizedBox(height: 10),
      _buildInfoBox(profit),
      SizedBox(height: 5),
      _buildInfoBox(cost),
      SizedBox(height: 5),
      _buildInfoBox(revenue),
      SizedBox(height: 15),
    ],
  );
}

Widget _buildInfoBox(String text) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 15),
    height: 60,
    decoration: BoxDecoration(
      color: Color.fromARGB(255, 0, 134, 175),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Center(
      child: Text(
        text,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    ),
  );
}

Widget _buildCostGrid(BuildContext context, List<String> labels) {
  return Padding(
    padding: EdgeInsets.all(15),
    child: GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        // crossAxisCount: MediaQuery.of(context).size.width < 900 ? 1 : 2,
        maxCrossAxisExtent: 600,
        mainAxisExtent: 75,
        // childAspectRatio: 1.5,
        crossAxisSpacing: 5,
        mainAxisSpacing: 2,
      ),
      itemCount: labels.length,
      itemBuilder: (context, index) {
        return Container(
          padding: EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 0, 134, 175),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 5,
              softWrap: true,
              labels[index],
              style: TextStyle(
                color: Colors.white,
                fontSize: MediaQuery.of(context).size.width < 600 ? 13 : 16,
              ),
            ),
          ),
        );
      },
    ),
  );
}

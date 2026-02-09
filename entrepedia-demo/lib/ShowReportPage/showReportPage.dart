import 'package:flutter/material.dart';

class ShowReportPage extends StatefulWidget {
  const ShowReportPage({super.key});

  @override
  _ShowReportPageState createState() => _ShowReportPageState();
}

class _ShowReportPageState extends State<ShowReportPage>
    with TickerProviderStateMixin {
  late TabController _yearTabController;
  late TabController _costTabController;

  @override
  void initState() {
    super.initState();
    _yearTabController = TabController(length: 2, vsync: this);
    _costTabController = TabController(length: 2, vsync: this);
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
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 0, 168, 219),
        toolbarHeight: 70,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 15),
              Container(
                height: 300,
                width: MediaQuery.of(context).size.width * 0.8,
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
                          fontWeight: FontWeight.bold,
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
                      tabs: [
                        Tab(text: "Year 1"),
                        Tab(text: "Year 2"),
                      ],
                      onTap: (_) {
                        setState(() {});
                      },
                    ),
                    Expanded(
                      child: TabBarView(
                        controller: _yearTabController,
                        children: [
                          _buildYearData("Profit:    ₹48,000",
                              "Cost:    ₹4,452,000", "Revenue:    ₹4,500,000"),
                          _buildYearData("Profit:    ₹2,016,000",
                              "Cost:    ₹6,134,000", "Revenue:    ₹8,150,000"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Container(
                height: 340,
                width: MediaQuery.of(context).size.width * 0.7,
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
                          fontWeight: FontWeight.bold,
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
                          _buildCostGrid(_yearTabController.index == 0
                              ? List.generate(
                                  6,
                                  (index) => [
                                        "Cost of service:   ₹2,016,000",
                                        "Marketing cost:   ₹1,500,000",
                                        "Website Maintenance cost:   ₹18,000",
                                        "Office Rent:   ₹180,000",
                                        "Salary of core team:   ₹480,000",
                                        "Setup Maintenance cost:   ₹96,000"
                                      ][index])
                              : List.generate(
                                  6,
                                  (index) => [
                                        "Cost of service:   ₹3,250,000",
                                        "Marketing cost:   ₹1,820,000",
                                        "Website Maintenance cost:   ₹25,000",
                                        "Office Rent:   ₹210,000",
                                        "Salary of core team:   ₹560,000",
                                        "Setup Maintenance cost:   ₹130,000",
                                      ][index])),
                          _buildCostGrid(_yearTabController.index == 0
                              ? List.generate(
                                  6,
                                  (index) => [
                                        "Cost of service:   ₹2,850,000",
                                        "Marketing cost:   ₹1,650,000",
                                        "Website Maintenance cost:   ₹22,000",
                                        "Office Rent:   ₹195,000",
                                        "Salary of core team:   ₹520,000",
                                        "Setup Maintenance cost:   ₹110,000",
                                      ][index])
                              : List.generate(
                                  6,
                                  (index) => [
                                        "Cost of service:   ₹3,100,000",
                                        "Marketing cost:   ₹1,750,000",
                                        "Website Maintenance cost:   ₹20,500",
                                        "Office Rent:   ₹200,000",
                                        "Salary of core team:   ₹540,000",
                                        "Setup Maintenance cost:   ₹125,000",
                                      ][index])),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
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
        color: Color.fromARGB(255, 0, 104, 135),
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

  Widget _buildCostGrid(List<String> labels) {
    return Padding(
      padding: EdgeInsets.all(15),
      child: GridView.builder(
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          // crossAxisCount: MediaQuery.of(context).size.width < 900 ? 1 : 2,
          maxCrossAxisExtent: MediaQuery.of(context).size.width * 0.5,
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
              color: Color.fromARGB(255, 0, 104, 135),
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
                  fontSize: MediaQuery.of(context).size.width < 700
                      ? MediaQuery.of(context).size.width * 0.02
                      : 13,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

class YearTableData {
  TextEditingController yearId;
  TextEditingController profit;
  TextEditingController cost;
  TextEditingController revenue;
  Cost variableCost;
  Cost fixedCost;

  YearTableData({
    required this.yearId,
    required this.profit,
    required this.cost,
    required this.revenue,
    required this.variableCost,
    required this.fixedCost,
  });
}

class Cost {
  TextEditingController costOfService;
  TextEditingController marketingCost;
  TextEditingController websiteMaintenanceCost;
  TextEditingController officeRent;
  TextEditingController salaryOfCoreTeam;
  TextEditingController setupMaintenanceCost;

  Cost({
    required this.costOfService,
    required this.marketingCost,
    required this.websiteMaintenanceCost,
    required this.officeRent,
    required this.salaryOfCoreTeam,
    required this.setupMaintenanceCost,
  });
}

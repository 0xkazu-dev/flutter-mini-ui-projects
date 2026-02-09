import 'package:flutter/material.dart';
import 'homePageModels.dart';

List<YearTableData> yearTableList = [y1, y2, y3, y4];

YearTableData y1 = YearTableData(
  yearId: TextEditingController(text: ("1")),
  profit: TextEditingController(text: ("10,000")),
  cost: TextEditingController(text: ("50,000")),
  revenue: TextEditingController(text: ("80,000")),
  variableCost: Cost(
    costOfService: TextEditingController(text: ("30,000")),
    marketingCost: TextEditingController(text: ("15,000")),
    websiteMaintenanceCost: TextEditingController(text: ("10,000")),
    officeRent: TextEditingController(text: ("25,000")),
    salaryOfCoreTeam: TextEditingController(text: ("40,000")),
    setupMaintenanceCost: TextEditingController(text: ("10,000")),
  ),
  fixedCost: Cost(
    costOfService: TextEditingController(text: ("35,000")),
    marketingCost: TextEditingController(text: ("18,000")),
    websiteMaintenanceCost: TextEditingController(text: ("12,000")),
    officeRent: TextEditingController(text: ("26,000")),
    salaryOfCoreTeam: TextEditingController(text: ("44,000")),
    setupMaintenanceCost: TextEditingController(text: ("12,000")),
  ),
);

YearTableData y2 = YearTableData(
  yearId: TextEditingController(text: ("2")),
  profit: TextEditingController(text: ("30,000")),
  cost: TextEditingController(text: ("60,000")),
  revenue: TextEditingController(text: ("1,00,000")),
  variableCost: Cost(
    costOfService: TextEditingController(text: ("40,000")),
    marketingCost: TextEditingController(text: ("25,000")),
    websiteMaintenanceCost: TextEditingController(text: ("12,000")),
    officeRent: TextEditingController(text: ("35,000")),
    salaryOfCoreTeam: TextEditingController(text: ("50,000")),
    setupMaintenanceCost: TextEditingController(text: ("15,000")),
  ),
  fixedCost: Cost(
    costOfService: TextEditingController(text: ("45,000")),
    marketingCost: TextEditingController(text: ("28,000")),
    websiteMaintenanceCost: TextEditingController(text: ("15,000")),
    officeRent: TextEditingController(text: ("40,000")),
    salaryOfCoreTeam: TextEditingController(text: ("54,000")),
    setupMaintenanceCost: TextEditingController(text: ("18,000")),
  ),
);

YearTableData y3 = YearTableData(
  yearId: TextEditingController(text: ("3")),
  profit: TextEditingController(text: ("75,000")),
  cost: TextEditingController(text: ("1,20,000")),
  revenue: TextEditingController(text: ("1,95,000")),
  variableCost: Cost(
    costOfService: TextEditingController(text: ("50,000")),
    marketingCost: TextEditingController(text: ("30,000")),
    websiteMaintenanceCost: TextEditingController(text: ("15,000")),
    officeRent: TextEditingController(text: ("40,000")),
    salaryOfCoreTeam: TextEditingController(text: ("60,000")),
    setupMaintenanceCost: TextEditingController(text: ("20,000")),
  ),
  fixedCost: Cost(
    costOfService: TextEditingController(text: ("52,000")),
    marketingCost: TextEditingController(text: ("34,000")),
    websiteMaintenanceCost: TextEditingController(text: ("16,000")),
    officeRent: TextEditingController(text: ("46,000")),
    salaryOfCoreTeam: TextEditingController(text: ("66,000")),
    setupMaintenanceCost: TextEditingController(text: ("28,000")),
  ),
);

YearTableData y4 = YearTableData(
  yearId: TextEditingController(text: ("4")),
  profit: TextEditingController(text: ("1,50,000")),
  cost: TextEditingController(text: ("2,00,000")),  
  revenue: TextEditingController(text: ("3,50,000")),
  variableCost: Cost(
    costOfService: TextEditingController(text: ("70,000")),
    marketingCost: TextEditingController(text: ("50,000")),
    websiteMaintenanceCost: TextEditingController(text: ("25,000")),
    officeRent: TextEditingController(text: ("60,000")),
    salaryOfCoreTeam: TextEditingController(text: ("80,000")),
    setupMaintenanceCost: TextEditingController(text: ("30,000")),
  ),
  fixedCost: Cost(
    costOfService: TextEditingController(text: ("77,000")),
    marketingCost: TextEditingController(text: ("55,000")),
    websiteMaintenanceCost: TextEditingController(text: ("24,000")),
    officeRent: TextEditingController(text: ("64,000")),
    salaryOfCoreTeam: TextEditingController(text: ("88,000")),
    setupMaintenanceCost: TextEditingController(text: ("34,000")),
  ),
);

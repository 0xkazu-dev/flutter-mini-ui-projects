import 'package:flutter/material.dart';

class CompanyData {
  Customer customer;
  Competition competition;
  RandD randD;
  Expenses expenses;
  Marketing marketing;

  CompanyData(
      {required this.customer,
      required this.competition,
      required this.randD,
      required this.expenses,
      required this.marketing});
}

class Customer {
  TextEditingController serviceDescription;
  TextEditingController serviceName;
  bool isIndividual;
  bool isCompany;
  TextEditingController customerDescription;
  TextEditingController customerCount;
  TextEditingController problemStatement;
  Customer({
    required this.serviceName,
    required this.serviceDescription,
    required this.customerDescription,
    required this.customerCount,
    required this.isCompany,
    required this.isIndividual,
    required this.problemStatement,
  });
}

class CompetitorDeatils {
  TextEditingController competitionSite;
  TextEditingController competitionName;
  CompetitorDeatils({
    required this.competitionSite,
    required this.competitionName,
  });
}

class Competition {
  List<CompetitorDeatils> competitors;
  bool betterServicePeople;
  bool betterSupportHardware;
  bool isEconomical;
  bool betterServiceQuality;
  TextEditingController competitionDescription;
  bool betterSupportSoftware;
  Competition({
    required this.competitors,
    required this.betterServicePeople,
    required this.betterSupportHardware,
    required this.isEconomical,
    required this.betterServiceQuality,
    required this.competitionDescription,
    required this.betterSupportSoftware,
  });
}

class Employee {
  TextEditingController employeeName;
  TextEditingController employeeMonthlySalary;
  Employee({
    required this.employeeName,
    required this.employeeMonthlySalary,
  });
}

class RandD {
  bool ownService;
  List<Employee> employees;
  TextEditingController servicePlanCreationTime;
  RandD({
    required this.employees,
    required this.ownService,
    required this.servicePlanCreationTime,
  });
}

class TeamMemberDetails {
  TextEditingController role;
  TextEditingController teamMemberName;
  TextEditingController teamMemberSalary;
  TeamMemberDetails({
    required this.teamMemberName,
    required this.role,
    required this.teamMemberSalary,
  });
}

class Expenses {
  TextEditingController serviceCreationTime;
  TextEditingController servicePersonsCount;
  TextEditingController servicePersonSalary;
  TextEditingController monthlyMaintenanceCost;
  TextEditingController initialSetupCost;
  TextEditingController initialSetupDescription;
  TextEditingController officeAmount;
  TextEditingController officeLocation;
  bool rentMonthly;
  TextEditingController websiteDevelopmentCost;
  TextEditingController websiteMaintenanceCost;
  List<TeamMemberDetails> teamMates;
  Expenses(
      {required this.initialSetupCost,
      required this.initialSetupDescription,
      required this.monthlyMaintenanceCost,
      required this.officeAmount,
      required this.officeLocation,
      required this.rentMonthly,
      required this.serviceCreationTime,
      required this.servicePersonSalary,
      required this.servicePersonsCount,
      required this.websiteDevelopmentCost,
      required this.websiteMaintenanceCost,
      required this.teamMates});
}

class Marketing {
  bool isEcommerce;
  bool distributors;
  bool catalog;
  bool salesPersonnel;
  TextEditingController marketingDescription;
  bool valueAddedResellers;
  List<YearMarketingData> yearsData;

  Marketing({
    required this.catalog,
    required this.distributors,
    required this.isEcommerce,
    required this.marketingDescription,
    required this.salesPersonnel,
    required this.valueAddedResellers,
    required this.yearsData,
  });
}

class YearMarketingData {
  int yearId;
  TextEditingController serviceInAYear;
  TextEditingController manDays1;
  TextEditingController manDays2;
  TextEditingController expectedRevenueEarned;
  TextEditingController hiringPeopleInAYear;
  TextEditingController costPerService;
  TextEditingController status;
  TextEditingController marketingBudget;
  TextEditingController returnOnAdSpent;

  YearMarketingData({
    required this.yearId,
    required this.serviceInAYear,
    required this.manDays1,
    required this.manDays2,
    required this.expectedRevenueEarned,
    required this.hiringPeopleInAYear,
    required this.costPerService,
    required this.status,
    required this.marketingBudget,
    required this.returnOnAdSpent,
  });
}

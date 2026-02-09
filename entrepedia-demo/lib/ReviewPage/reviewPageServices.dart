import 'package:entrepedia_demo/ReviewPage/ReviewPageModels.dart';
import 'package:flutter/material.dart';

CompanyData dummy = CompanyData(
    customer: dummy_customer,
    competition: dummy_competition,
    expenses: dummy_expenses,
    marketing: dummy_marketing,
    randD: dummy_rd);

Customer dummy_customer = Customer(
  serviceDescription: TextEditingController(
      text:
          ("We specialize in producing high-quality books tailored for various educational institutions and publishers. Our work involves content development, editing, designing, printing, and distribution to ensure engaging and well-structured learning materials. We collaborate with authors, educators, and designers to create books that meet academic standards and market demands.")),
  serviceName: TextEditingController(text: ("Astragen")),
  isIndividual: false,
  isCompany: true,
  customerDescription: TextEditingController(text: ("Schools")),
  customerCount: TextEditingController(text: ("2500")),
  problemStatement:
      TextEditingController(text: ("Providing books to children for studying")),
);

Competition dummy_competition = Competition(
  competitors: [
    CompetitorDeatils(
      competitionSite: TextEditingController(text: ("varsity.com")),
      competitionName: TextEditingController(text: ("Varsity")),
    ),
    CompetitorDeatils(
      competitionSite: TextEditingController(text: ("example.com")),
      competitionName: TextEditingController(text: ("example")),
    ),
  ],
  betterServicePeople: true,
  betterSupportHardware: true,
  isEconomical: false,
  betterServiceQuality: true,
  competitionDescription: TextEditingController(
      text:
          ("This company produces same kind of books like we produce but for different schools")),
  betterSupportSoftware: false,
);

RandD dummy_rd = RandD(
  ownService: true,
  employees: [
    Employee(
      employeeName: TextEditingController(text: ("Harsha")),
      employeeMonthlySalary: TextEditingController(text: ("1,00,000")),
    ),
    Employee(
      employeeName: TextEditingController(text: ("Jilani")),
      employeeMonthlySalary: TextEditingController(text: ("1,10,000")),
    ),
  ],
  servicePlanCreationTime: TextEditingController(text: ("2 months")),
);

Expenses dummy_expenses = Expenses(
    serviceCreationTime: TextEditingController(text: ("6 months")),
    servicePersonsCount: TextEditingController(text: ("10")),
    servicePersonSalary: TextEditingController(text: ("40,000")),
    monthlyMaintenanceCost: TextEditingController(text: ("10,000")),
    initialSetupCost: TextEditingController(text: ("50,000")),
    initialSetupDescription: TextEditingController(
        text:
            ("Astragen is a book production company which produces text books and notebooks for schools")),
    officeAmount: TextEditingController(text: ("1,00,000")),
    officeLocation: TextEditingController(text: ("Vijayawada")),
    rentMonthly: true,
    websiteDevelopmentCost: TextEditingController(text: ("1,00,000")),
    websiteMaintenanceCost: TextEditingController(text: ("50,000")),
    teamMates: [
      TeamMemberDetails(
        role: TextEditingController(text: ("HR")),
        teamMemberName: TextEditingController(text: ("Jamalath Basha")),
        teamMemberSalary: TextEditingController(text: ("75,000")),
      ),
      TeamMemberDetails(
        role: TextEditingController(text: ("TR")),
        teamMemberName: TextEditingController(text: ("Aakram")),
        teamMemberSalary: TextEditingController(text: ("75,000")),
      ),
    ]);

Marketing dummy_marketing = Marketing(
    isEcommerce: true,
    distributors: true,
    catalog: true,
    marketingDescription: TextEditingController(text: ("description...")),
    salesPersonnel: true,
    valueAddedResellers: true,
    yearsData: [DummyYear1, DummyYear2, DummyYear3]);

YearMarketingData DummyYear1 = YearMarketingData(
  yearId: 1,
  costPerService: TextEditingController(text: ("10,000")),
  expectedRevenueEarned: TextEditingController(text: ("5,00,000")),
  serviceInAYear: TextEditingController(text: ("4")),
  status: TextEditingController(text: ("Working")),
  hiringPeopleInAYear: TextEditingController(text: ("20")),
  manDays1: TextEditingController(text: ("30")),
  returnOnAdSpent: TextEditingController(text: "5,00,000"),
  manDays2: TextEditingController(text: ("40")),
  marketingBudget: TextEditingController(text: ("1,00,000")),
);

YearMarketingData DummyYear2 = YearMarketingData(
  yearId: 2,
  costPerService: TextEditingController(text: ("10,000")),
  expectedRevenueEarned: TextEditingController(text: ("5,00,000")),
  serviceInAYear: TextEditingController(text: ("4")),
  status: TextEditingController(text: ("Working")),
  hiringPeopleInAYear: TextEditingController(text: ("20")),
  manDays1: TextEditingController(text: ("30")),
  returnOnAdSpent: TextEditingController(text: "5,00,000"),
  manDays2: TextEditingController(text: ("40")),
  marketingBudget: TextEditingController(text: ("1,00,000")),
);

YearMarketingData DummyYear3 = YearMarketingData(
  yearId: 1,
  costPerService: TextEditingController(text: ("10,000")),
  expectedRevenueEarned: TextEditingController(text: ("5,00,000")),
  serviceInAYear: TextEditingController(text: ("4")),
  status: TextEditingController(text: ("Working")),
  hiringPeopleInAYear: TextEditingController(text: ("20")),
  manDays1: TextEditingController(text: ("30")),
  returnOnAdSpent: TextEditingController(text: "5,00,000"),
  manDays2: TextEditingController(text: ("40")),
  marketingBudget: TextEditingController(text: ("1,00,000")),
);

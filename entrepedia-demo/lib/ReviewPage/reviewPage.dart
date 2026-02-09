import 'package:entrepedia_demo/ReviewPage/reviewPageServices.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_dash/flutter_dash.dart';

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key});

  @override
  _ReviewPageState createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Center(child: Text("Review")),
        toolbarHeight: 70,
        automaticallyImplyLeading: false,
        leading: Icon(
          Icons.home,
        ),
        backgroundColor: Color.fromARGB(255, 0, 168, 219),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          Padding(padding: EdgeInsets.only(right: 10)),
        ],
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              blueContainer(context,
                  text: "Customer", icon: Icon(Icons.person)),
              Container(
                width: MediaQuery.of(context).size.width - 30,
                // height: MediaQuery.of(context).size.height ,
                color: const Color.fromARGB(255, 255, 255, 255),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(padding: EdgeInsets.only(top: 15)),
                    Text(
                      "1) Define your Service?",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Describe your service",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    SizedBox(
                      height: 60,
                      child: CustomTextFieldParagraphs(
                          labelText: dummy.customer.serviceDescription.text),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Service name",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(labelText: dummy.customer.serviceName.text),
                    SizedBox(height: 40),
                    Text(
                      "2) Let us know about your customer?",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Individual (individual)",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomCheckBox(
                      value: dummy.customer.isIndividual,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Company (business)",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomCheckBox(
                      value: dummy.customer.isCompany,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Please mention specific details about your customer",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.customer.customerDescription.text),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Do you have an estimate, on the total number of customers you can target in the market?",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.customer.customerCount.text),
                    SizedBox(
                      height: 40,
                    ),
                    Text(
                      "3) How is your Service solving a problem for your customer?",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Description about the problem being solved",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    CustomTextField(
                        labelText: dummy.customer.problemStatement.text),
                    SizedBox(
                      height: 40,
                    ),
                  ],
                ),
              ),
              blueContainer(context,
                  text: "Competition", icon: Icon(Icons.emoji_events)),
              Container(
                // height: 780,
                width: MediaQuery.of(context).size.width - 30,
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "4) Understanding your competition!",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: dummy.competition.competitors.length,
                        itemBuilder: (context, index) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Competitor ${index + 1} Details",
                                style: TextStyle(
                                    color:
                                        const Color.fromARGB(255, 13, 151, 190),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Text(
                                "Website",
                                style: TextStyle(
                                    color: Colors.black, fontSize: 12),
                              ),
                              SizedBox(height: 8),
                              CustomTextField(
                                labelText: dummy.competition.competitors[index]
                                    .competitionSite.text,
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Text(
                                "Competitor name",
                                style: TextStyle(
                                    color: Colors.black, fontSize: 12),
                              ),
                              SizedBox(height: 8),
                              CustomTextField(
                                labelText: dummy.competition.competitors[index]
                                    .competitionName.text,
                              ),
                              SizedBox(
                                height: 20,
                              ),
                            ],
                          );
                        }),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "5) How are you different from your competition?",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Better service people",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    CustomCheckBox(
                      value: dummy.competition.betterServicePeople,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Better support hardware",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomRadioButtons(
                      label1: "true",
                      label2: "false",
                      groupValue:
                          dummy.competition.betterSupportHardware.toString(),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Economical",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomRadioButtons(
                      label1: "true",
                      label2: "false",
                      groupValue: dummy.competition.isEconomical.toString(),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Better service quality",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomRadioButtons(
                      label1: "true",
                      label2: "false",
                      groupValue:
                          dummy.competition.betterServiceQuality.toString(),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Description",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText:
                            dummy.competition.competitionDescription.text),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Better support software",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomCheckBox(
                      value: dummy.competition.betterSupportSoftware,
                    ),
                    SizedBox(
                      height: 40,
                    )
                  ],
                ),
              ),
              blueContainer(context,
                  text: "R&D", icon: Icon(Icons.monitor_sharp)),
              Container(
                // height: 490,
                width: MediaQuery.of(context).size.width - 30,
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "6) Will you create your own service?",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Creating your own product or service",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomCheckBox(
                      value: dummy.randD.ownService,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: dummy.randD.employees.length,
                        itemBuilder: (context, index) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Employee ${index + 1} Details",
                                style: TextStyle(
                                    color:
                                        const Color.fromARGB(255, 13, 151, 190),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Text(
                                "Employee name",
                                style: TextStyle(
                                    color: Colors.black, fontSize: 12),
                              ),
                              SizedBox(height: 8),
                              CustomTextField(
                                  labelText: dummy.randD.employees[index]
                                      .employeeName.text),
                              SizedBox(
                                height: 20,
                              ),
                              Text(
                                "Monthly salary",
                                style: TextStyle(
                                    color: Colors.black, fontSize: 12),
                              ),
                              SizedBox(height: 8),
                              CustomTextField(
                                  labelText: dummy.randD.employees[index]
                                      .employeeMonthlySalary.text),
                              SizedBox(
                                height: 20,
                              ),
                            ],
                          );
                        }),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "7) Time required to research and create a service plan by R&D team in months?",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Number of months",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.randD.servicePlanCreationTime.text),
                    SizedBox(
                      height: 40,
                    )
                  ],
                ),
              ),
              blueContainer(context,
                  text: "Expenses", icon: Icon(Icons.attach_money_sharp)),
              Container(
                // height: 1800,
                width: MediaQuery.of(context).size.width - 30,
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "8) Time taken to provide the service in days",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Duration of a single service",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.expenses.serviceCreationTime.text),
                    SizedBox(
                      height: 40,
                    ),
                    Text(
                      "9) Manpower needed to complete the service?",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Number of service persons required",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.expenses.servicePersonsCount.text),
                    SizedBox(
                      height: 40,
                    ),
                    Text(
                      "10) Monthly salary for the person providing the service",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Monthly salary per service person",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.expenses.servicePersonSalary.text),
                    SizedBox(
                      height: 40,
                    ),
                    Text(
                      "11) Initial setup cost",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Monthly maintenance cost",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.expenses.monthlyMaintenanceCost.text),
                    SizedBox(height: 20),
                    Text(
                      "Initial setup cost",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.expenses.initialSetupCost.text),
                    SizedBox(height: 20),
                    Text(
                      "Description of the initial setup",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.expenses.initialSetupDescription.text),
                    SizedBox(
                      height: 40,
                    ),
                    Text(
                      "12) Location to run your company office",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Amount",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.expenses.officeAmount.text),
                    SizedBox(height: 20),
                    Text(
                      "Location",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.expenses.officeLocation.text),
                    SizedBox(height: 20),
                    Text(
                      "Rent (Monthly)",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomCheckBox(
                      value: dummy.expenses.rentMonthly,
                    ),
                    SizedBox(
                      height: 40,
                    ),
                    Text(
                      "13) Website development cost",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Amount",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.expenses.websiteDevelopmentCost.text),
                    SizedBox(
                      height: 40,
                    ),
                    Text(
                      "14) Website maintenance cost",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Amount",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.expenses.websiteMaintenanceCost.text),
                    SizedBox(
                      height: 40,
                    ),
                    Text(
                      "15) Salaries for the team members",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: dummy.competition.competitors.length,
                        itemBuilder: (context, index) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Team Member ${index + 1} Details",
                                style: TextStyle(
                                    color:
                                        const Color.fromARGB(255, 13, 151, 190),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Text(
                                "Role",
                                style: TextStyle(
                                    color: Colors.black, fontSize: 12),
                              ),
                              SizedBox(height: 8),
                              CustomTextField(
                                  labelText: dummy
                                      .expenses.teamMates[index].role.text),
                              SizedBox(height: 20),
                              Text(
                                "Name",
                                style: TextStyle(
                                    color: Colors.black, fontSize: 12),
                              ),
                              SizedBox(height: 8),
                              CustomTextField(
                                  labelText: dummy.expenses.teamMates[index]
                                      .teamMemberName.text),
                              SizedBox(height: 20),
                              Text(
                                "Monthly salary",
                                style: TextStyle(
                                    color: Colors.black, fontSize: 12),
                              ),
                              SizedBox(height: 8),
                              CustomTextField(
                                  labelText: dummy.expenses.teamMates[index]
                                      .teamMemberSalary.text),
                              SizedBox(
                                height: 20,
                              ),
                            ],
                          );
                        }),
                    SizedBox(
                      height: 20,
                    )
                  ],
                ),
              ),
              blueContainer(context,
                  text: "Marketing", icon: Icon(Icons.campaign_sharp)),
              Container(
                width: MediaQuery.of(context).size.width - 30,
                // height: 1430,
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "16) Channel for selling your service",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "eCommerce",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    CustomCheckBox(
                      value: dummy.marketing.isEcommerce,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Distributors",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    CustomCheckBox(
                      value: dummy.marketing.distributors,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Catalog",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomRadioButtons(
                      label1: "true",
                      label2: "false",
                      groupValue: dummy.marketing.catalog.toString(),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Sales personnel",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomRadioButtons(
                      label1: "true",
                      label2: "false",
                      groupValue: dummy.marketing.salesPersonnel.toString(),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Description",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomTextField(
                        labelText: dummy.marketing.marketingDescription.text),
                    SizedBox(height: 20),
                    Text(
                      "Value added resellers",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    CustomRadioButtons(
                      label1: "true",
                      label2: "false",
                      groupValue:
                          dummy.marketing.valueAddedResellers.toString(),
                    ),
                    SizedBox(
                      height: 40,
                    ),
                    Text(
                      "17) Marketing plan",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width - 30,
                // height: 500,
                child: ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: dummy.marketing.yearsData.length,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Year ${index + 1} Details",
                            style: TextStyle(
                                color: const Color.fromARGB(255, 13, 151, 190),
                                fontSize: 14,
                                fontWeight: FontWeight.w600),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Text(
                            "Projected number of services you can provide in year",
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                          SizedBox(height: 8),
                          CustomTextField(
                              labelText: dummy.marketing.yearsData[index]
                                  .serviceInAYear.text),
                          SizedBox(height: 20),
                          Text(
                            "Number of man days available for your planned number of service persons (number of service persons x 22 days x 12 months)",
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                          SizedBox(height: 8),
                          CustomTextField(
                              labelText: dummy
                                  .marketing.yearsData[index].manDays1.text),
                          SizedBox(height: 20),
                          Text(
                            "Expected revenue earned",
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                          SizedBox(height: 8),
                          CustomTextField(
                              labelText: dummy.marketing.yearsData[index]
                                  .expectedRevenueEarned.text),
                          SizedBox(height: 20),
                          Text(
                            "Number of service people you plan to hire in year",
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                          SizedBox(height: 8),
                          CustomTextField(
                              labelText: dummy.marketing.yearsData[index]
                                  .hiringPeopleInAYear.text),
                          SizedBox(height: 20),
                          Text(
                            "Cost per service",
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                          SizedBox(height: 8),
                          CustomTextField(
                              labelText: dummy.marketing.yearsData[index]
                                  .costPerService.text),
                          SizedBox(height: 20),
                          Text(
                            "Status",
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                          SizedBox(height: 8),
                          CustomTextField(
                              labelText:
                                  dummy.marketing.yearsData[index].status.text),
                          SizedBox(
                            height: 20,
                          ),
                          Text(
                            "Marketing budget for the year",
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                          SizedBox(height: 8),
                          CustomTextField(
                              labelText: dummy.marketing.yearsData[index]
                                  .marketingBudget.text),
                          SizedBox(height: 20),
                          Text(
                            "Return on advertising spent(1-4)",
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                          SizedBox(height: 8),
                          CustomTextField(
                              labelText: dummy.marketing.yearsData[index]
                                  .returnOnAdSpent.text),
                          SizedBox(height: 20),
                          Text(
                            "Man days needed to provide that service",
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                          SizedBox(height: 8),
                          CustomTextField(
                              labelText: dummy
                                  .marketing.yearsData[index].manDays2.text),
                          SizedBox(height: 40),
                        ],
                      );
                    }),
              )
            ],
          ),
        ),
      ),
    );
  }
}

Container blueContainer(BuildContext context,
    {required String text, required Icon icon}) {
  return Container(
    color: Color.fromARGB(255, 219, 0, 131),
    height: 80,
    width: MediaQuery.of(context).size.width,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(padding: EdgeInsets.only(left: 20)),
        Text(
          text,
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.w600, fontSize: 20),
        ),
        Spacer(),
        Icon(
          icon.icon,
          color: Colors.white,
        ),
        Padding(padding: EdgeInsets.only(right: 20))
      ],
    ),
  );
}

class CustomTextField extends StatelessWidget {
  final String labelText;

  const CustomTextField({
    required this.labelText,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      // expands: true,
      keyboardType: TextInputType.multiline,
      // maxLines: null,
      minLines: null,
      enabled: false,
      cursorColor: Colors.black,
      decoration: InputDecoration(
        focusColor: Colors.black,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black),
        ),
        // labelText: labelText,
        label:
            // Expanded(
            //     child:
            Text(
          labelText,
          overflow: TextOverflow.ellipsis,
          maxLines: 3,
          // )
        ),
        border: const OutlineInputBorder(),
        labelStyle: TextStyle(
          fontSize: 12,
          color: const Color.fromARGB(135, 0, 0, 0),
        ),
      ),
    );
  }
}

class CustomTextFieldParagraphs extends StatelessWidget {
  final String labelText;

  const CustomTextFieldParagraphs({
    required this.labelText,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      expands: true,
      keyboardType: TextInputType.multiline,
      maxLines: null,
      minLines: null,
      enabled: false,
      cursorColor: Colors.black,
      decoration: InputDecoration(
        focusColor: Colors.black,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black),
        ),
        // labelText: labelText,
        label:
            // Expanded(
            //     child:
            Text(
          labelText,
          overflow: TextOverflow.ellipsis,
          maxLines: 20,
          // )
        ),
        border: const OutlineInputBorder(),
        labelStyle: TextStyle(
          fontSize: 12,
          color: const Color.fromARGB(135, 0, 0, 0),
        ),
      ),
    );
  }
}

class CustomRadioButtons extends StatelessWidget {
  final String groupValue;
  final String label1;
  final String label2;
  const CustomRadioButtons(
      {super.key,
      required this.groupValue,
      required this.label1,
      required this.label2});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Radio<String>(
          value: label1,
          groupValue: groupValue,
          onChanged: (value) {},
          activeColor: const Color.fromARGB(120, 0, 0, 0),
        ),
        Text(
          label1,
          style: TextStyle(fontSize: 12, color: Colors.black),
        ),
        SizedBox(width: 20),
        Radio<String>(
          value: label2,
          groupValue: groupValue,
          onChanged: (value) {},
          activeColor: const Color.fromARGB(120, 0, 0, 0),
        ),
        Text(
          label2,
          style: TextStyle(
              fontSize: 12, color: const Color.fromARGB(120, 0, 0, 0)),
        ),
      ],
    );
  }
}

class CustomCheckBox extends StatelessWidget {
  final bool value;
  const CustomCheckBox({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      activeColor: Color.fromARGB(120, 0, 54, 81),
      checkColor: Color.fromARGB(255, 255, 255, 255),
      value: value,
      onChanged: (bool? newValue) {},
    );
  }
}

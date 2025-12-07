import 'package:expense_management_app/app/common_widgets/back_button.dart';
import 'package:expense_management_app/app/modules/total_balance/view_model/total_balance_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';


class TotalBalanceView extends GetView<TotalBalanceController> {
  const TotalBalanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Total Balance',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600),),
        leading: CommonBackButton.backButton(onTap: (){Get.back(result: 'back');}
        ),

      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Obx(() {
            final totalIncome = controller.totalSalary.value;
            final totalExpense = controller.totalExpense.value;
            final totalBalance = totalIncome-totalExpense;
            final filteredList = controller.transactionList;
        
            return Column(
              children: [
                // ======= Balance Card =======
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xff204AEF),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "Total Balance",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "৳${totalBalance.toStringAsFixed(2)}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          balanceInfo("Income", totalIncome, Colors.green),
                          balanceInfo("Expense", totalExpense, Colors.red),
                        ],
                      ),
                    ],
                  ),
                ),
        
                const SizedBox(height: 20),
        
                // ======= Month Filter =======
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: controller.previousMonth,
                      icon: const Icon(Icons.arrow_left, color: Colors.black54),
                    ),
                    Text(
                      controller.formattedMonth(),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    IconButton(
                      onPressed: controller.nextMonth,
                      icon: const Icon(Icons.arrow_right, color: Colors.black54),
                    ),
                  ],
                ),
        
                const SizedBox(height: 10),
        
                // ======= Transaction List =======
                filteredList.isEmpty
                    ? const Center(
                  child: Text(
                    "No transactions for this month",
                    style: TextStyle(color: Colors.black54),
                  ),
                )
                    : ListView.builder(
                  itemCount: filteredList.length,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final tx = filteredList[index];
                    double amount = double.tryParse(tx.amount ?? "0") ?? 0;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                tx.type=='Expense'
                                    ? Icons.arrow_downward
                                    : Icons.arrow_upward,
                                color: tx.type == 'Income'
                                    ? Colors.green
                                    : Colors.red,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    tx.title??'',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    tx.selectedDate??'',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Text(
                            (tx.type == "Income"  ? "+ " : "- ") +
                                "\$${amount.abs().toStringAsFixed(2)}",
                            style: TextStyle(
                              color: tx.type == 'Income' 
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            );
          }),
        ),
      ),

    );
  }

  Widget balanceInfo(String title, double amount, Color color) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
        const SizedBox(height: 4),
        Text(
          "৳${amount.toStringAsFixed(2)}",
          style: TextStyle(
            color: color,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

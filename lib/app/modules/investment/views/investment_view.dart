import 'package:expense_management_app/app/common_widgets/investment_cart.dart';
import 'package:expense_management_app/app/modules/investment/view_model/investment_controller.dart';
import 'package:expense_management_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:expense_management_app/app/common_widgets/back_button.dart';


class InvestmentView extends GetView<InvestmentController> {
  const InvestmentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F3F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Investments',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        leading: CommonBackButton.backButton(onTap: () {
          Get.back(result: 'back');
        }),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Obx(() {

              return Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xff264DF0),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Total Investment",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "৳${controller.totalInvestment.toStringAsFixed(2)}",
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 8),
            Container(
              child: Obx(() {
                if (controller.investmentList.isEmpty) {
                  return const Center(child: Text('No investments yet'));
                }
        
                return ListView.builder(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  itemCount: controller.investmentList.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = controller.investmentList[index];
        
                    Color categoryColor;
                    switch (item.category!.toLowerCase()) {
                      case 'bank':
                        categoryColor = Colors.blueAccent;
                        break;
                      case 'business':
                        categoryColor = Color(0xff264DF0).withOpacity(0.7);
                        break;
                      default:
                        categoryColor = Color(0xff264DF0).withOpacity(1);
                    }
                    return InvestmentCart.investmentCart(investTitle: item.investTitle??'', date: item.date??'', profit: item.profit??0, amount: item.amount??0, categoryColor: categoryColor, category: item.category??'');
        
                    // return Container(
                    //   margin: const EdgeInsets.only(bottom: 12),
                    //   padding: const EdgeInsets.symmetric(
                    //       horizontal: 16, vertical: 14),
                    //   decoration: BoxDecoration(
                    //     color: Colors.white,
                    //     borderRadius: BorderRadius.circular(16),
                    //     boxShadow: [
                    //       BoxShadow(
                    //         color: Colors.grey.withOpacity(0.15),
                    //         blurRadius: 8,
                    //         offset: const Offset(0, 4),
                    //       ),
                    //     ],
                    //   ),
                    //   child: Row(
                    //     children: [
                    //       Container(
                    //         height: 48,
                    //         width: 48,
                    //         decoration: BoxDecoration(
                    //           color: categoryColor.withOpacity(0.2),
                    //           borderRadius: BorderRadius.circular(12),
                    //         ),
                    //         child: Icon(
                    //           _getIcon(item.category),
                    //           color: categoryColor,
                    //         ),
                    //       ),
                    //       const SizedBox(width: 16),
                    //       Expanded(
                    //         child: Column(
                    //           crossAxisAlignment: CrossAxisAlignment.start,
                    //           children: [
                    //             Text(
                    //               item.investTitle,
                    //               style: const TextStyle(
                    //                   fontWeight: FontWeight.w600, fontSize: 14),
                    //             ),
                    //             const SizedBox(height: 4),
                    //             Text(
                    //               item.date,
                    //               style: TextStyle(
                    //                   color: Colors.grey.shade600, fontSize: 12),
                    //             ),
                    //           ],
                    //         ),
                    //       ),
                    //       Column(
                    //         crossAxisAlignment: CrossAxisAlignment.end,
                    //         children: [
                    //           Text(
                    //             "\$${item.amount}",
                    //             style: const TextStyle(
                    //                 fontWeight: FontWeight.w600, fontSize: 14),
                    //           ),
                    //           const SizedBox(height: 4),
                    //           Text(
                    //             "${item.profit > 0 ? '+' : ''}${item.profit.toStringAsFixed(1)}%",
                    //             style: TextStyle(
                    //               color: item.profit >= 0
                    //                   ? Colors.green
                    //                   : Colors.redAccent,
                    //               fontWeight: FontWeight.w500,
                    //               fontSize: 12,
                    //             ),
                    //           ),
                    //         ],
                    //       ),
                    //     ],
                    //   ),
                    // );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff264DF0),
        onPressed: () async {
        var  result =  await Get.toNamed(Routes.ADD_INVESTMENT);
        print("Back to investment page ${result}");
        if(result =='back')
          {
            controller.fetchInvestmentList();
          }
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  IconData _getIcon(String category) {
    switch (category.toLowerCase()) {
      case 'bank':
        return Icons.account_balance;
      case 'business':
        return Icons.business_center;
      default:
        return Icons.trending_up;
    }
  }
}

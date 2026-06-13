import 'package:hoprise/model/user_model.dart';
import 'package:hoprise/screens/Distributor/my_income_report_screen/monthly_income_statement.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../providers/distributor_provider.dart';
import '../routing/app_pages.dart';
import '../screens/Distributor/my_income_report_screen/matching_income_print_screen.dart';
import '../screens/Distributor/my_income_report_screen/monthly_combined_print_report.dart';
import 'order_list_model.dart';

class DataTableModel<T> {
  bool selected;
  T model;

  DataTableModel(this.selected, this.model);
}

class DataSource<T> extends DataTableSource {
  List<DataTableModel<T>> dataList;
  BuildContext context;

  @override
  DataRow getRow(int index) {
    if (T == BankDepositViewModel) {
      return getBankDepositDetailRow(index);
    } else if (T == AccountSummaryViewTableModel) {
      return getAccountSummaryTableDetailRow(index);
    } else if (T == ViewOrderTableModel) {
      return getViewOrderTableDetailRow(index);
    } else if (T == GetPurchaseListTableModel) {
      return getPurchaseListTableDetailRow(index);
    } else if (T == GetMatchingIncomeReportlModel) {
      return getMatchingIncomeTableDetailRow(index);
    } else if (T == GetMonthlyCombinedIncomeModel) {
      return getMonthlyCombinedIncomeTableDetailRow(index);
    } else if (T == GetRewardIncomeModel) {
      return getRewardIncomeTableDetailRow(index);
    } else if (T == GetSponsorTeamReportModel) {
      return getSponsorTeamTableDetailRow(index);
    } else if (T == GetDirectSponsorIdModel) {
      return getDirectSponsorIdTableDetailRow(index);
    } else if (T == ShoppingVoucherModel) {
      return getShoppingVoucherIdTableDetailRow(index);
    } else if (T == RepurchaseIncomeModel) {
      return getRepurchaseIncomeTableDetailRow(index);
    } else if (T == DirectIntroducerIdModel) {
      return getDirectIntroducerIdTableDetailRow(index);
    } else if (T == DivaClubMemberModel) {
      return getDivaClubMemberTableDetailRow(index);
    } else if (T == DownLineAllModel) {
      return getDownlineAllTableDetailRow(index);
    } else if (T == MeetingViewModel) {
      return getMeetingViewTableDetailRow(index);
    }
    // else if (T == MatchingTeamReportModel) {
    //   return getMatchingReportLeftSideDetailRow(index);
    // }
    else if (T == QuickBuyTableListModel) {
      return getQuickBuyTableDetailRow(index);
    }
    else if (T == IntroducerTeamModel) {
      return getIntroducerTeamDetailRow(index);
   }
    else {
      return getBankDepositDetailRow(index);
    }
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => dataList.length;

  @override
  int get selectedRowCount =>
      dataList.where((element) => element.selected).length;

  DataSource(
    this.dataList,
    this.context,
  );

  DataRow getBankDepositDetailRow(int index) {
    var model = dataList[index].model as BankDepositViewModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        DataCell(
          Text(
            '${index + 1}',
            textAlign: TextAlign.center,
          ),
        ),
        DataCell(Text(
          model.trNo.toString(),
        )),
        DataCell(
          Text("${model.paidToCompanyBank}"),
        ),
        DataCell(
          Text("${model.depositeBranchName}"),
        ),
        DataCell(
          Text(model.depositeBranchIfscCode.toString()),
        ),
        DataCell(Text(model.depositeDate.toString())),
        DataCell(Text(model.depositeAmount.toString())),
        DataCell(Text(model.slipImgData.toString())),
        DataCell(Text(model.status.toString())),
      ],
    );
  }

  DataRow getAccountSummaryTableDetailRow(int index) {
    var model = dataList[index].model as AccountSummaryViewTableModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        DataCell(
          Text(
            '${index + 1}',
            textAlign: TextAlign.center,
          ),
        ),
        DataCell(Text(
          model.voucherDate,
        )),
        DataCell(
          Text(model.particulars),
        ),
        DataCell(
          Text(model.remark),
        ),
        DataCell(
          Text(model.drAmount.toString()),
        ),
        DataCell(Text(model.crAmount.toString())),
        DataCell(
          Text(
            '${model.balance.toStringAsFixed(2)} CR',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  DataRow getViewOrderTableDetailRow(int index) {
    var model = dataList[index].model as ViewOrderTableModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        DataCell(
          Text(
            '${index + 1}',
            textAlign: TextAlign.center,
          ),
        ),
        DataCell(Text(
          model.orderNo.toString(),
        )),
        DataCell(
          Text(model.orderDate),
        ),
        DataCell(
          Text(model.freightCharges.toString()),
        ),
        DataCell(
          Text(model.amount.toString()),
        ),
        DataCell(Text(model.totalPv.toString())),
        DataCell(Text(model.totalBv.toString())),
        DataCell(Text(model.saleType.toString())),
        DataCell(Text(model.orderStatus.toString())),
      ],
    );
  }

  DataRow getPurchaseListTableDetailRow(int index) {
    var model = dataList[index].model as GetPurchaseListTableModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        DataCell(
          Text(
            '${index + 1}',
            textAlign: TextAlign.center,
          ),
        ),
        DataCell(Text(
          model.roundOff.toString(),
        )),
        DataCell(
          Text(model.billNo.toString()),
        ),
        DataCell(
          Text(model.billDate.toString()),
        ),
        DataCell(
          Text(model.billValue.toString()),
        ),
        DataCell(Text(model.totalPv.toString())),
        DataCell(Text(model.totalBv.toString())),
        DataCell(Text(model.saleType.toString())),
        DataCell(Text(model.dispatchRemark.toString())),
      ],
    );
  }

  DataRow getMatchingIncomeTableDetailRow(int index) {
    var model = dataList[index].model as GetMatchingIncomeReportlModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        DataCell(
          Text(
            '${index + 1}',
            textAlign: TextAlign.center,
          ),
        ),
        DataCell(Text(
          model.payoutId.toString(),
        )),
        DataCell(
          Text(model.payoutDate.toString()),
        ),
        DataCell(
          Text(model.lsidePv.toString()),
        ),
        DataCell(
          Text(model.rsidePv.toString()),
        ),
        DataCell(Text(model.matchingIncome.toString())),
        DataCell(
          InkWell(
            onTap: () async {
              // Fetch dynamic mentorship data
              final provider = context.read<DistributorProvider>();
              final mentorshipData =
                  await provider.fetchMentorshipData(model.payoutId);

              if (mentorshipData != null) {
                // Show dialog with dynamic data
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Center(
                        child: Text(
                          "MENTORSHIP INCENTIVE ID'S",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16, // Set a smaller font size
                          ),
                          textAlign: TextAlign.center, // Ensure text is center-aligned
                        ),
                      ),

                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Table(
                            border: TableBorder.all(color: Colors.black),
                            columnWidths: const {
                              0: FixedColumnWidth(120), // Label column width
                              1: FlexColumnWidth(), // Value column flexible width
                            },
                            children: [
                              _buildTableRow('SR. NO.', mentorshipData.srNo.toString()),
                              _buildTableRow(
                                  'USER ID', mentorshipData.username),
                              _buildTableRow('NAME', mentorshipData.name),
                              _buildTableRow('MATCHING INCENTIVE',
                                  mentorshipData.matchingIncome.toString()),
                            ],
                          ),
                          SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              mentorshipData.matchingIncome.toString(),
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // Close dialog
                          },
                          child: Text('CLOSE'),
                        ),
                      ],
                    );
                  },
                );
              } else {
                // Show error message if data fetch fails
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Failed to load data.')),
                );
              }
            },
            child: Text(
              model.mentorshipIncentive.toString(),
              style: TextStyle(
                color: Colors.blue,
                decoration: TextDecoration
                    .underline, // Add underline for clickable appearance
              ),
            ),
          ),
        ),
        DataCell(Text(model.totalAmount.toString())),
        // DataCell(Text(model.le.toString())),
        DataCell(Text(model.tds.toString())),
        DataCell(Text(model.payAmount.toString())),
        DataCell(Text(model.paidStatus.toString())),
        DataCell(Text(model.payoutDate.toString())),
        DataCell(
          InkWell(
            onTap: () async{
              // Add your print functionality or any other action here
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MatchingIncomePrintScreen(
                    payoutId: model.payoutId, // Pass the dynamic payoutId
                  ),
                ),
              );
            },
            child: Text(
              'Print',
              style: TextStyle(
                color: Colors.blue, // Set the text color to blue
                decoration: TextDecoration.underline, // Optional: Adds underline for clickable appearance
              ),
            ),
          ),
        ),


      ],
    );
  }

  DataRow getMonthlyCombinedIncomeTableDetailRow(int index) {
    var model = dataList[index].model as GetMonthlyCombinedIncomeModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        DataCell(
          InkWell(
            onTap: () async{
              // Add your print functionality or any other action here
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MonthlyCombinedPrintReport(
                    payout_id: int.parse(model.payoutId), // Convert the String to an int
                  ),
                ),
              );
            },
            child: Text(
              'Print',
              style: TextStyle(
                color: Colors.blue, // Set the text color to blue
                decoration: TextDecoration.underline, // Optional: Adds underline for clickable appearance
              ),
            ),
          ),
        ),

        DataCell(Text(
          model.srNo.toString(),
        )),
        DataCell(
          Text(model.monthName),
        ),
        DataCell(
          Text(model.monthDate),
        ),
        DataCell(
          Text(model.totalIncome.toString()),
        ),
      ],
    );
  }

  /// Helper method to build a TableRow
  TableRow _buildTableRow(String label, String value) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            label,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            value,
            style: TextStyle(fontWeight: FontWeight.normal),
          ),
        ),
      ],
    );
  }

  DataRow getRewardIncomeTableDetailRow(int index) {
    var model = dataList[index].model as GetRewardIncomeModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        // DataCell(
        //   Text(
        //     '${index + 1}',
        //     textAlign: TextAlign.center,
        //   ),
        // ),
        DataCell(Text(
          model.srNo.toString(),
        )),
        DataCell(
          Text(model.period.toString()),
        ),
        DataCell(
          Text(model.rewardAmount.toString()),
        ),
        DataCell(
          Text(model.paidStatus.toString()),
        ),
        DataCell(
          Text(model.paidDate.toString()),
        ),
      ],
    );
  }

  DataRow getSponsorTeamTableDetailRow(int index) {
    var model = dataList[index].model as GetSponsorTeamReportModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        // DataCell(
        //   Text(
        //     '${index + 1}',
        //     textAlign: TextAlign.center,
        //   ),
        // ),
        DataCell(Text(
          model.username.toString(),
        )),
        DataCell(
          Text(model.name.toString()),
        ),
        DataCell(
          Text(model.totalBv.toString()),
        ),
        DataCell(
          Text(model.selfBv.toString()),
        ),
        DataCell(
          Text(model.groupBv.toString()),
        ),
        DataCell(
          Text(model.selfGroupBv.toString()),
        ),
        DataCell(
          Text(model.bonusBv.toString()),
        ),
        DataCell(
          Text(model.totalPv.toString()),
        ),
        DataCell(
          Text(model.rank.toString()),
        ),
      ],
    );
  }

  DataRow getDirectSponsorIdTableDetailRow(int index) {
    var model = dataList[index].model as GetDirectSponsorIdModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        // DataCell(
        //   Text(
        //     '${index + 1}',
        //     textAlign: TextAlign.center,
        //   ),
        // ),
        DataCell(Text(
          model.srNo.toString(),
        )),
        DataCell(
          Text(model.joindate.toString()),
        ),
        DataCell(
          Text(model.username.toString()),
        ),
        DataCell(
          Text(model.name.toString()),
        ),
        DataCell(
          Text(model.mobile.toString()),
        ),
        DataCell(
          Text(model.joinside.toString()),
        ),
        DataCell(
          Text(model.greenDate.toString()),
        ),
        DataCell(
          Text(model.selfPv.toString()),
        ),
        DataCell(
          Text(model.totalIds.toString()),
        ),
      ],
    );
  }

  DataRow getShoppingVoucherIdTableDetailRow(int index) {
    var model = dataList[index].model as ShoppingVoucherModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        DataCell(
          Text(
            '${index + 1}',
            textAlign: TextAlign.center,
          ),
        ),
        DataCell(Text(
          model.orderId.toString(),
        )),
        DataCell(
          Text(model.createdonDisplay.toString()),
        ),
        DataCell(
          Text(model.totalAmount.toString()),
        ),
      ],
    );
  }

  DataRow getRepurchaseIncomeTableDetailRow(int index) {
    var model = dataList[index].model as RepurchaseIncomeModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        // DataCell(
        //   Text(
        //     '${index + 1}',
        //     textAlign: TextAlign.center,
        //   ),
        // ),
        DataCell(
          InkWell(
            onTap: () async{
              // Add your print functionality or any other action here
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MonthlyIncomeStatement(
                    payoutid: model.payoutId, // Pass the dynamic payoutId
                  ),
                ),
              );
            },
            child: Text(
              'Print',
              style: TextStyle(
                color: Colors.blue, // Set the text color to blue
                decoration: TextDecoration.underline, // Optional: Adds underline for clickable appearance
              ),
            ),
          ),
        ),
        DataCell(Text(
          model.payoutId.toString(),
        )),
        DataCell(
          Text(model.payoutName.toString()),
        ),
        DataCell(
          Text(model.selfBv.toString()),
        ),
        DataCell(
          Text(model.groupBv.toString()),
        ),
        DataCell(
          Text(model.totalAmount.toString()),
        ),
        DataCell(
          Text(model.performanceBonus.toString()),
        ),
        DataCell(
          Text(model.rewardAmount.toString()),
        ),

        DataCell(
          Text(model.tds.toString()),
        ),
        DataCell(
          Text(model.payAmount.toString()),
        ),
        DataCell(
          Text(model.paidStatus.toString()),
        ),
        DataCell(
          Text(model.paidDate.toString()),
        ),
      ],
    );
  }

  DataRow getDirectIntroducerIdTableDetailRow(int index) {
    var model = dataList[index].model as DirectIntroducerIdModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        // DataCell(
        //   Text(
        //     '${index + 1}',
        //     textAlign: TextAlign.center,
        //   ),
        // ),
        DataCell(Text(
          model.srNo.toString(),
        )),
        DataCell(
          Text(model.joindate.toString()),
        ),
        DataCell(
          Text(model.username.toString()),
        ),
        DataCell(
          Text(model.name.toString()),
        ),
        DataCell(
          Text(model.mobile.toString()),
        ),
        DataCell(
          Text(model.joinside.toString()),
        ),
        DataCell(
          Text(model.greenDate.toString()),
        ),
        DataCell(
          Text(model.selfPv.toString()),
        ),
        DataCell(
          Text(model.totalIds.toString()),
        ),
      ],
    );
  }

  DataRow getDivaClubMemberTableDetailRow(int index) {
    var model = dataList[index].model as DivaClubMemberModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        // DataCell(
        //   Text(
        //     '${index + 1}',
        //     textAlign: TextAlign.center,
        //   ),
        // ),
        DataCell(Text(
          model.srNo.toString(),
        )),
        DataCell(
          Text(model.username.toString()),
        ),
        DataCell(
          Text(model.mobile1.toString()),
        ),
        DataCell(
          Text(model.stateName.toString()),
        ),
        DataCell(
          Text(model.city.toString()),
        ),
        DataCell(
          Text(model.packageName.toString()),
        ),
        DataCell(
          Text(model.billDate.toString()),
        ),
      ],
    );
  }

  DataRow getDownlineAllTableDetailRow(int index) {
    var model = dataList[index].model as DownLineAllModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        // DataCell(
        //   Text(
        //     '${index + 1}',
        //     textAlign: TextAlign.center,
        //   ),
        // ),
        DataCell(Text(
          model.srNo.toString(),
        )),
        DataCell(
          Text(model.joindate.toString()),
        ),
        DataCell(
          Text(model.username.toString()),
        ),
        DataCell(
          Text(model.name.toString()),
        ),
        DataCell(
          Text(model.mobile.toString()),
        ),
        DataCell(
          Text(model.joinside.toString()),
        ),
        DataCell(
          Text(model.rank.toString()),
        ),
        DataCell(
          Text(model.kycStatus.toString()),
        ),
        DataCell(
          Text(model.idStatus.toString()),
        ),
      ],
    );
  }

  DataRow getMeetingViewTableDetailRow(int index) {
    var model = dataList[index].model as MeetingViewModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
        (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        // DataCell(
        //   Text(
        //     '${index + 1}',
        //     textAlign: TextAlign.center,
        //   ),
        // ),
        DataCell(Text(
          model.reqId.toString(),
        )),
        DataCell(
          Text(model.reqDate.toString()),
        ),
        DataCell(
          Text(model.leaderUsername.toString()),
        ),
        DataCell(
          Text(model.leaderName.toString()),
        ),
        DataCell(
          Text(model.leaderMobileNo.toString()),
        ),
        DataCell(
          Text(model.tDate.toString()),
        ),
        DataCell(
          Text(model.tTime.toString()),
        ),
        DataCell(
          Text(model.dayName.toString()),
        ),
        DataCell(
          Text(model.tLocation.toString()),
        ),
        DataCell(
          Text(model.tVenue.toString()),
        ),
        DataCell(
          Text(model.status.toString()),
        ),
      ],
    );
  }

  DataRow getMatchingReportLeftSideDetailRow(int index) {
    // final SideTeam team = model.lSideTeam[index];

    final SideTeam model = dataList[index].model as SideTeam;
    return DataRow.byIndex(
      index: index,
      cells: <DataCell>[
        DataCell(Text(model.srNo.toString())),
        DataCell(Text(model.memberId)),
        DataCell(Text(model.memberName)),
        DataCell(Text(model.matchingId)),
        DataCell(Text(model.greenDate)),
        DataCell(Text(model.selfPv.toString())),
        DataCell(Text(model.kycStatus)),
      ],
    );
  }
  DataRow getQuickBuyTableDetailRow(int index) {
    var model = dataList[index].model as QuickBuyTableListModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
            (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        DataCell(
          Text(
            model.srNo.toString(),
          ),
        ),
        DataCell(Text(
          model.name.toString(),
        )),
        DataCell(
          Text(model.mrp.toString()),
        ),
        DataCell(
          Text(model.hsnCode.toString()),
        ),
        DataCell(
          Text(model.saleprice.toString()),
        ),
        DataCell(
          Text(model.saleprice.toString()),
        ),
        DataCell(
          Text(model.bv.toString()),
        ),
        DataCell(
          Text(model.saleprice.toString()),
        ),
      ],
    );
  }
  DataRow getIntroducerTeamDetailRow(int index) {
    var model = dataList[index].model as IntroducerTeamModel;
    return DataRow.byIndex(
      color: MaterialStateProperty.resolveWith<Color?>(
            (Set<MaterialState> states) {
          return Colors.transparent; // Default color
        },
      ),
      index: index,
      cells: <DataCell>[
        // DataCell(
        //   Text(
        //     '${index + 1}',
        //     textAlign: TextAlign.center,
        //   ),
        // ),
        DataCell(Text(
          model.username.toString(),
        )),
        DataCell(
          Text(model.name.toString()),
        ),
        DataCell(
          Text(model.totalPv.toString()),
        ),
        DataCell(
          Text(model.selfBv.toString()),
        ),
        DataCell(
          Text(model.groupBv.toString()),
        ),
        DataCell(
          Text(model.selfGroupBv.toString()),
        ),
        DataCell(
          Text(model.bonusBv.toString()),
        ),
        DataCell(
          Text(model.totalBv.toString()),
        ),
        DataCell(
          Text(model.rank.toString()),
        ),
      ],
    );
  }
}

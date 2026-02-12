import 'package:customer/view/wallet_transactions/wallet_transaction_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:shimmer/shimmer.dart';
import '../../core/styles/colorsRes.dart';
import '../../provider/data/global_data/global_user_data.dart';
import '../../utils/headings.dart';
import '../bottom_nav/widgets/my_customapp_bar.dart';
import '../wallet/cubit/wallet_bal_cubit.dart';
import '../wallet/cubit/wallet_bal_state.dart';
import '../wallet/cubit/wallet_historycubit_class.dart';

class WalletTransactions extends StatefulWidget {
  const WalletTransactions({super.key, required this.showAppbar});

  final bool showAppbar;

  @override
  State<WalletTransactions> createState() => _WalletTransactionsState();
}

class _WalletTransactionsState extends State<WalletTransactions> {
  bool showDatePicker = false;

  _filterDates() {
    setState(() {
      showDatePicker = !showDatePicker;
    });

    print('showDatePicker value $showDatePicker');
  }

  @override
  void initState() {
    final walletCubit = context.read<WalletBalCubit>();

    showDatePicker = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          widget.showAppbar
              ? MyCustomAppbar(
                screenName: 'Wallet History',
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: BlocBuilder<WalletBalCubit, WalletBalanceState>(
                      builder: (context, state) {
                        if (state is WalletBalanceLoadingState) {
                          return Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(width: 5),

                                Container(
                                  width: 20,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                        if (state is WalletBalanceLoadedState) {
                          return Padding(
                            padding: const EdgeInsets.only(
                              right: 15.0,
                              bottom: 8.0,
                            ),
                            child: InkWell(
                              onTap: () {
                                _filterDates();
                              },
                              child: Container(
                                height: 35,
                                width: 35,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Center(
                                    child: Image.asset(
                                      'assets/images/filter.png',
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }

                        return BlocBuilder<WalletBalCubit, WalletBalanceState>(
                          builder: (context, state) {
                            final cubit = context.read<WalletBalCubit>();

                            return Padding(
                              padding: const EdgeInsets.only(
                                right: 15.0,
                                bottom: 8.0,
                              ),
                              child: InkWell(
                                onTap: () {
                                  _filterDates();
                                },
                                child: Container(
                                  height: 35,
                                  width: 35,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(6.0),
                                    child: Center(
                                      child: Image.asset(
                                        'assets/images/filter.png',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
                centerTitle: true,
              )
              : null,
      body: BlocBuilder<WalletBalCubit, WalletBalanceState>(
        builder: (context, state) {
          final cubit = context.read<WalletBalCubit>();

          String fromDate = cubit.fromDate;
          String toDate = cubit.toDate;

          if (state is WalletBalanceUpdatedState) {
            fromDate = state.fromDate;
            toDate = state.toDate;
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                Visibility(
                  visible: showDatePicker ? true : false,
                  child: CustomText(
                    text: 'Select Date',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Visibility(
                  visible: showDatePicker ? true : false,
                  child: SizedBox(height: 30),
                ),
                Visibility(
                  visible: showDatePicker ? true : false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: 'From:',
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                              SizedBox(height: 5),
                              InkWell(
                                onTap: () {
                                  cubit.selectDate(context, isFrom: true);
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: ColorsRes.buttonColor,
                                      width: 3,
                                    ),
                                    borderRadius: BorderRadius.circular(5.0),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Center(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.calendar_month,
                                            color: Colors.grey.shade400,
                                            size: 18,
                                          ),
                                          SizedBox(width: 10),
                                          CustomText(
                                            text: cubit.showFromDate,
                                            fontSize: 12,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: 'To:',
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                              SizedBox(height: 5),
                              InkWell(
                                onTap: () {
                                  cubit.selectDate(context, isFrom: false);
                                  if (cubit.isToDateSelected) {
                                    setState(() {
                                      showDatePicker = false;
                                    });
                                    setState(() {});

                                  }
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: ColorsRes.buttonColor,
                                      width: 3,
                                    ),
                                    borderRadius: BorderRadius.circular(5.0),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Center(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.calendar_month,
                                            color: Colors.grey.shade400,
                                            size: 18,
                                          ),
                                          SizedBox(width: 10),
                                          CustomText(
                                            text: cubit.showToDate,
                                            fontSize: 12,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                      ],
                    ),
                  ),
                ),

                Visibility(
                  visible: showDatePicker ? true : false,
                  child: SizedBox(height: 30),
                ),
                Expanded(child: WalletTransactionList(fromDate: fromDate,toDate: toDate,)),
              ],
            ),
          );
        },
      ),
    );
  }
}

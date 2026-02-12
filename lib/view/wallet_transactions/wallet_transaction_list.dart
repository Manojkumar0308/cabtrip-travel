import 'package:customer/view/wallet/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shimmer/shimmer.dart';
import '../../core/styles/colorsRes.dart';
import '../../provider/data/global_data/global_user_data.dart';
import '../../utils/headings.dart';
import '../profile/widgets/transaction_widget.dart';
import '../wallet/cubit/wallet_bal_cubit.dart';
import '../wallet/cubit/wallet_bal_state.dart';
import '../wallet/cubit/wallet_historycubit_class.dart';
import '../wallet/models/wallet_history.dart';

class WalletTransactionList extends StatefulWidget {
  final bool enableRefresh;
  final int? length;
  final String? fromDate;
  final String? toDate;

  const WalletTransactionList({
    super.key,
    this.enableRefresh = true,
    this.length,
    this.fromDate,
    this.toDate,
  });

  @override
  State<WalletTransactionList> createState() => _WalletTransactionListState();
}

class _WalletTransactionListState extends State<WalletTransactionList> {
  late WalletHistoryCubit walletCubit;
  late WalletBalCubit walletBalCubit;
  final ScrollController _scrollController = ScrollController();

  List<WalletHistoryData> allTransactions = [];
  int currentPage = 1;
  bool isLoading = false;
  bool hasMore = true;
  bool hasShownToast = false;

  @override
  void initState() {
    super.initState();
    walletCubit = context.read<WalletHistoryCubit>();
    walletBalCubit = context.read<WalletBalCubit>();
    _initLoad();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100) {
        if (!isLoading && hasMore) {
          _loadMore();
        } else if (!hasMore && !hasShownToast) {
          hasShownToast = true;
          Fluttertoast.showToast(msg: "No more transactions found");
        }
      }
    });
  }

  Future<void> _initLoad() async {
    setState(() {
      currentPage = 1;
      allTransactions.clear();
      hasMore = true;
      hasShownToast = false;
    });
walletBalCubit.resetDateFilters();

    await _loadMore(isInitial: true);
  }

  Future<void> _loadMore({bool isInitial = false}) async {
    setState(() => isLoading = true);

    final fDate = walletBalCubit.fromDate;
    final tDate = walletBalCubit.toDate;

    final response = await AmountRepository().getWalletHistory(
      GlobalUser.userData?.id ?? 'N/A',
      fDate,
      tDate,
      currentPage.toString(),
      '12',
    );

    if (response.status == true && response.data != null) {
      final newData = response.data!;
      if (newData.isEmpty) {
        setState(() => hasMore = false);
        if (!isInitial && !hasShownToast) {
          hasShownToast = true;
          Fluttertoast.showToast(msg: "No more transactions found");
        }
      } else {
        setState(() {
          allTransactions.addAll(newData);
          currentPage++;
          if (newData.length < 10) {
            hasMore = false;
          }
        });
      }
    } else {
      setState(() => hasMore = false);
      if (!isInitial && !hasShownToast) {
        hasShownToast = true;
        Fluttertoast.showToast(msg: "No transactions found");
      }
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<WalletBalCubit, WalletBalanceState>(
      listener: (context, state) {
        if (state is WalletBalanceUpdatedState &&
            state.isFromDateSelected &&
            state.isToDateSelected) {
          _initLoad(); // 👈 Refresh list when new dates selected
        }
      },
      child: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (isLoading && allTransactions.isEmpty) {
      return _buildLoadingShimmer();
    }

    if (allTransactions.isEmpty && !isLoading) {
      return _buildEmptyView();
    }

    final listView = ListView.builder(
      shrinkWrap: true,
      controller: _scrollController,
      physics: widget.enableRefresh
          ? const AlwaysScrollableScrollPhysics()
          : const NeverScrollableScrollPhysics(),
      itemCount: allTransactions.length,
      itemBuilder: (context, index) {
        final tx = allTransactions[index];
        return TransactionWidget(
          title: tx.subject.toString(),
          amount: tx.txnAmt.toString(),
          dateTime: tx.addDate.toString(),
          type: tx.creditDebitType ?? 'N/A',
        );
      },
    );

    return Stack(
      children: [
        widget.enableRefresh
            ? RefreshIndicator(
          backgroundColor: ColorsRes.buttonColor,
          color: Colors.white,
          onRefresh: _initLoad,
          child: listView,
        )
            : listView,
        if (isLoading && allTransactions.isNotEmpty)
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorsRes.buttonColor,
                ),
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLoadingShimmer() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 10,
      itemBuilder: (_, index) {
        return Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ColorsRes.buttonColor.withOpacity(0.3),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 5,
                  child: Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      color: Colors.grey.shade300,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/transfer.png', height: 120, width: 120),
          const SizedBox(height: 10),
          CustomText(text: "No transactions found"),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}

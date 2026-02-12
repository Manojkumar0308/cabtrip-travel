import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/routes/routes_constant.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../logic/base_state.dart';
import '../../utils/headings.dart';
import '../../view/wallet/cubit/wallet_bal_cubit.dart';
import '../../view/wallet/cubit/wallet_bal_state.dart';
import '../const/svg/AppSVG.dart';

class CustomAppbar extends StatelessWidget
    implements PreferredSizeWidget {
  String screenName = '';
  Color? backgroundColor = Colors.white;
  bool showActions = false;
  bool? centerTitle;
  final bool fromNotification;
  CustomAppbar(
      {super.key,
      required this.screenName,
      this.backgroundColor,
      required this.showActions,
        this.fromNotification = false,
      });
  @override
  Widget build(BuildContext context) {
    print('from Notification value $fromNotification');
    return AppBar(
      backgroundColor: backgroundColor,
      automaticallyImplyLeading: true,
      centerTitle: centerTitle?? true,
      leading: fromNotification
          ? IconButton(
        icon: Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () {

          context.clearAndPush( routePath: RoutesConstant.BOTTOM_NAV, extra: {});
        },
      )
          : null,
      title: Text(
        screenName,
        style: context.titleStyle.copyWith(
          fontSize: 22,
        ),
      ),
      actions: [
        if (showActions)
          InkWell(
            onTap: (){
              context.push(RoutesConstant.NOTIFICATIONS);
            },
            child: screenName == 'Review & Pay'?BlocBuilder<WalletBalCubit, WalletBalanceState>(
              builder: (context, state) {
                final bal = context.read<WalletBalCubit>();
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
                          decoration: BoxDecoration(shape: BoxShape.circle),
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
                final balance =  state.walletBalanceModel.data;
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          AppSVG.amountWallet,
                          height: 20,
                          width: 20,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(width: 5),

                        CustomText(
                          text: 'Bal:₹ ${balance?.split('.')[0]}',
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                  );
                }
                return SizedBox.shrink();

              },
            ): Padding(
              padding: const EdgeInsets.only(right: 10),
              child: SvgPicture.asset(
                AppSVG.notification,
                height: 22,
                width: 22,
              ),
            ),
          ),
      ],

    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}


import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../style/app_colors.dart';
import '../style/text_styles.dart';

class TodoTabBar extends StatelessWidget {

  const TodoTabBar({
    super.key,
    this.scrollable = true,
    required this.length,
    this.initialIndex = 0,
    required this.tabs,
    this.onTap,
  });

  final bool scrollable;
  final int length;
  final int initialIndex;
  final List<Widget> tabs;
  final Function(int value,)? onTap;

  @override
  Widget build (BuildContext context,) {
    return DefaultTabController(
      length: length,
      initialIndex: initialIndex,
      child: TabBar(
        isScrollable: scrollable,
        indicatorColor: AppColors.buttonPrimary,
        labelStyle: AppTextStyles.of(context,).medium16,
        labelColor: AppColors.buttonPrimary,
        unselectedLabelStyle: AppTextStyles.of(context,).regular16,
        unselectedLabelColor: AppColors.iconText,
        onTap: (idx,) => onTap?.call(idx,),
        tabs: tabs.map(
                (tab,) => Tab(
              child: tab,
            )
        ).toList(),
        tabAlignment: TabAlignment.start,
      ),
    );
  }
}
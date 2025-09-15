import 'package:flutter/material.dart';

class EmptyWidget extends StatelessWidget {
  final Future Function() refresh;
  final Widget? empty;
  const EmptyWidget({super.key, required this.refresh, this.empty});

  @override
  Widget build(BuildContext context) {
    //TODO - pagination
    return RefreshIndicator(
      onRefresh: () => refresh(),
      child: SingleChildScrollView(
        physics:
            AlwaysScrollableScrollPhysics(), // مهمة لتمكين السحب حتى بدون عناصر
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * .3),
            Center(child: Icon(Icons.warning_amber)),
            SizedBox(height: MediaQuery.of(context).size.height * .02),
            empty != null ? empty! : Center(child: Text("No Data")),
          ],
        ),
      ),
    );
  }
}

class SliverEmptyWidget extends StatelessWidget {
  final Future Function() refresh;
  SliverEmptyWidget({super.key, required this.refresh});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([EmptyWidget(refresh: refresh)]),
    );
  }
}

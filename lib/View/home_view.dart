import 'package:flutter/material.dart';
import 'package:newss/Widgets/categoires_listview.dart';
import 'package:newss/Widgets/news_list_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text("News", style: TextStyle(color: Colors.black)),
            Text("Cloud", style: TextStyle(color: Colors.orange)),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: CategoiresListview()),
            const SliverToBoxAdapter(child: SizedBox(height: 32)),
            const NewsListView(), // هنا الـ NewsListView بتجيب الأخبار جوه نفسها
          ],
        ),
      ),
    );
  }
}
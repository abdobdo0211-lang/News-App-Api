import 'package:flutter/widgets.dart';
import 'package:newss/Widgets/category_card.dart';
import 'package:newss/models/category_model.dart';

class CategoiresListview extends StatelessWidget {
 CategoiresListview({super.key});

  final List<CategoryModel> categorys = [
  CategoryModel(image: "images/business.avif", categoryName: "Business"),

  CategoryModel(image: "images/entertaiment.avif", categoryName: "Entertaiment"),

  CategoryModel(image: "images/general.avif", categoryName: "General"),

  CategoryModel(image: "images/health.avif", categoryName: "Health"),

  CategoryModel(image: "images/science.avif", categoryName: "Science"),

  CategoryModel(image: "images/sports.avif", categoryName: "Sports"),

  CategoryModel(image: "images/technology.jpeg", categoryName: "Technology"),

  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: ListView.builder(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: categorys.length,
        itemBuilder: (context, index) {
          return CategoryCard(category: categorys[index],);
        },
      ),
    );
  }
}

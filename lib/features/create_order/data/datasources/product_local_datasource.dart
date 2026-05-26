import 'package:dartz/dartz.dart';
import 'package:my_order/core/gen/assets.gen.dart';
import 'package:my_order/features/create_order/data/datasources/abstruct/product_datasource.dart';
import 'package:my_order/features/create_order/data/models/order_type.dart';
import 'package:my_order/features/home/data/models/product_model.dart';

class ProductLocalDatasource implements ProductDatasource {
  @override
  Future<Either<String, List<ProductModel>>> getProducts(OrderType type) {
    return Future.delayed(
      Duration(seconds: 3),
      () => right(
        [
          ProductModel(
            id: 0,
            name: 'بيتزا',
            description: 'بيتزا الفصول الأربعة',
            price: 100000,
            imageUrl: Assets.images.pizza.path,
            type: OrderType.food,
          ),
          ProductModel(
            id: 1,
            name: 'همبرجر',
            description: 'برجر بلحم البقر',
            price: 50000,
            imageUrl: Assets.images.burger.path,
            type: OrderType.food,
          ),
          ProductModel(
            id: 2,
            name: 'سمك فيليه',
            description: 'وجبة سمك فيليه مقلي',
            price: 80000,
            imageUrl: Assets.images.fish.path,
            type: OrderType.food,
          ),

          // Grocereas
          ProductModel(
            id: 3,
            name: 'علبة مناديل',
            description: 'علبة مناديل حجم متوسط',
            price: 10000,
            imageUrl: Assets.images.tissue.path,
            type: OrderType.groceries,
          ),
          ProductModel(
            id: 4,
            name: 'مناديل حمام',
            description: 'مناديل حمام حجم متوسط متوسط',
            price: 5000,
            imageUrl: Assets.images.toiletTissue.path,
            type: OrderType.groceries,
          ),
          ProductModel(
            id: 4,
            name: 'لاصق ورق',
            description: 'لاصق ورق حجم صغير',
            price: 2000,
            imageUrl: Assets.images.mart.path,
            type: OrderType.groceries,
          ),
          ProductModel(
            id: 5,
            name: 'لاصق وجهين',
            description: 'لاصق بوجهين متعدد الإستخدامات',
            price: 10000,
            imageUrl: Assets.images.doubleFaceMart.path,
            type: OrderType.groceries,
          ),
          ProductModel(
            id: 6,
            name: 'ربطة خبز',
            description: 'ربطة خبز 12 رغيف',
            price: 4000,
            imageUrl: Assets.images.breade.path,
            type: OrderType.groceries,
          ),
          ProductModel(
            id: 7,
            name: 'صفد بيض',
            description: 'صفد بيض 30 بيضة',
            price: 25000,
            imageUrl: Assets.images.eggs.path,
            type: OrderType.groceries,
          ),
          ProductModel(
            id: 8,
            name: 'جبنة بيضة',
            description: 'جبنة بيضة الكيلو ب36 ألف',
            price: 36000,
            imageUrl: Assets.images.whiteCheese.path,
            type: OrderType.groceries,
          ),
          ProductModel(
            id: 9,
            name: 'جبنة موزاريلا',
            description: 'جبنة موزاريلا قالب 700غرام',
            price: 25000,
            imageUrl: Assets.images.mozzarellaCheese.path,
            type: OrderType.groceries,
          ),
          ProductModel(
            id: 10,
            name: 'جزر',
            description: 'جزر بلدي',
            price: 8000,
            imageUrl: Assets.images.carrots.path,
            type: OrderType.groceries,
          ),
          ProductModel(
            id: 11,
            name: 'صحون طاولة',
            description: 'مجموعة صحون طاولة',
            price: 60000,
            imageUrl: Assets.images.plate.path,
            type: OrderType.groceries,
          ),
          ProductModel(
            id: 11,
            name: 'فنجان قهوة',
            description: 'فنجان قهوة مع صحن',
            price: 20000,
            imageUrl: Assets.images.cup.path,
            type: OrderType.groceries,
          ),
          ProductModel(
            id: 12,
            name: 'ملعقة طاولة',
            description: 'ملعقة طاولة ستانلس ستيل',
            price: 5000,
            imageUrl: Assets.images.spon.path,
            type: OrderType.groceries,
          ),
          ProductModel(
            id: 13,
            name: 'شوكة طاولة',
            description: 'ملعقة طعام ستانلس ستيل',
            price: 5000,
            imageUrl: Assets.images.fork.path,
            type: OrderType.groceries,
          ),
          // dessers
          ProductModel(
            id: 14,
            name: 'كيكة فراولة',
            description: 'كيكة فراولة صغيرة',
            price: 30000,
            imageUrl: Assets.images.strawberryShortcake.path,
            type: OrderType.food,
          ),
          ProductModel(
            id: 15,
            name: 'كيكة شوكولا بالفريز',
            description: 'كيكة شوكولا بالفريز صغيرة',
            price: 30000,
            imageUrl: Assets.images.chocolateStrawberryCake.path,
            type: OrderType.food,
          ),
        ].where((element) => element.type == type).toList(),
      ),
    );
  }
}

import 'package:asood/features/market/presentation/blocs/edit_product/edit_product_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ProductModel {
  String? product;
  String? market;
  String? type;
  String? name;
  String? description;
  String? technicalDetail;
  String? subCategory;
  List<String>? keywords;
  int? stock;
  int? price;
  int? mainPrice;
  int? colleaguePrice;
  int? marketerPrice;
  int? maximumSellPrice;
  String? publishStatus;
  String? requiredProduct;
  String? giftProduct;
  bool? isMarketer;
  bool? isRequirement;
  String? tag;
  String? tagPosition;
  String? sellType;
  int? shipCost;
  String? shipCostPayType;
  List<XFile>? image;

  ProductModel({
    this.market,
    this.product,
    this.type,
    this.name,
    this.description,
    this.technicalDetail,
    this.subCategory,
    this.keywords,
    this.stock,
    this.price,
    this.requiredProduct,
    this.giftProduct,
    this.isMarketer,
    this.sellType,
    this.shipCost,
    this.shipCostPayType,
    this.publishStatus,
    this.tagPosition,
    this.mainPrice,
    this.colleaguePrice,
    this.marketerPrice,
    this.maximumSellPrice,
    this.isRequirement,
    this.tag,
    this.image,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    print("incoming data $data");

    return ProductModel()
      ..product = data["product"]
      ..market = data["market"]
      ..name = data['name']
      ..description = data['description']
      ..technicalDetail = data['technical_detail']
      ..keywords =
          (data['keywords'] as List?)?.map((e) => e.toString()).toList()
      ..stock = data['stock']
      // prices are STRING in API → convert safely
      ..mainPrice = _parsePrice(data['main_price'])
      ..subCategory = data["sub_category_title"]
      ..colleaguePrice = _parsePrice(data['colleague_price'])
      ..marketerPrice = _parsePrice(data['marketer_price'])
      ..maximumSellPrice = _parsePrice(data['maximum_sell_price'])
      ..requiredProduct = data['required_product']
      ..giftProduct = data['gift_product']
      ..isMarketer = data['is_marketer']
      ..publishStatus = data['status']
      ..tag = data['tag']
      ..tagPosition = data['tag_position']
      ..sellType = data['sell_type']
      ..shipCostPayType = data['ship_cost_pay_type']
      // images → XFile (network URLs)
      ..image =
          (data['images'] as List?)?.map((e) => XFile(e['image'])).toList();
  }

  static int _parsePrice(dynamic value) {
    if (value == null) return 0;
    return int.tryParse(value.toString().split('.').first) ?? 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['market'] = market;
    data['type'] = type;
    data['name'] = name;
    data['description'] = description;
    data['technical_detail'] = technicalDetail;
    data['sub_category'] = subCategory;
    data['keywords'] = keywords;
    data['stock'] = stock;
    data['price'] = price;
    data['gift_product'] = giftProduct ?? "";
    data['required_product'] = requiredProduct ?? "";
    data['is_marketer'] = isMarketer;
    data['sell_type'] = sellType;
    data['ship_cost'] = shipCost;
    data['ship_cost_pay_type'] = shipCostPayType;
    data['status'] = publishStatus;
    data['tag_position'] = tagPosition;
    data['main_price'] = mainPrice;
    if (colleaguePrice != null) {
      data['colleague_price'] = colleaguePrice;
    }
    if (marketerPrice != null) {
      data['marketer_price'] = marketerPrice;
    }
    if (maximumSellPrice != null) {
      data['maximum_sell_price'] = maximumSellPrice;
    }
    data['is_requirement'] = isRequirement;
    data['tag'] = tag;

    return data;
  }

  @override
  String toString() {
    return '''
ProductModel(
  product: $product,
  market: $market,
  type: $type,
  name: $name,
  description: $description,
  technicalDetail: $technicalDetail,
  subCategory: $subCategory,
  keywords: $keywords,
  stock: $stock,
  price: $price,
  mainPrice: $mainPrice,
  colleaguePrice: $colleaguePrice,
  marketerPrice: $marketerPrice,
  maximumSellPrice: $maximumSellPrice,
  publishStatus: $publishStatus,
  requiredProduct: $requiredProduct,
  giftProduct: $giftProduct,
  isMarketer: $isMarketer,
  isRequirement: $isRequirement,
  tag: $tag,
  tagPosition: $tagPosition,
  sellType: $sellType,
  shipCost: $shipCost,
  shipCostPayType: $shipCostPayType,
  image: ${image?.map((x) => x.name).toList()},
)
''';
  }
}

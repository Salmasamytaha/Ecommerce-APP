
import 'package:hive/hive.dart';
@HiveType(typeId: 2)
class CartItem  extends HiveObject{
  @HiveField(0)  final int productId;
  @HiveField(1)  final String title;
  @HiveField(2)  final double price;
  @HiveField(3)  int quantity;
  @HiveField(4)  final String thumbnail;

  CartItem({required this.productId, required this.title, required this.price, required this.quantity, required this.thumbnail});
  Map<String,dynamic>toMap(){
    return{
      'title':title,
      'price':price,
      'quantity':quantity,
      'thumbnail':thumbnail,
    };
  }
  factory CartItem.fromMap(int productId,Map<String,dynamic> map ){
    return CartItem(productId: productId, title: map ['title'], price: map ['price'], quantity:map['quantity'], thumbnail:map['thumbnail'] );
  }


}

class CartItemAdapter extends TypeAdapter<CartItem>{
  @override
  final int typeId=2;
  @override
  CartItem read(BinaryReader reader){
    final numOfFields =reader.readByte();
    final fields=<int,dynamic>{
      for(int i=0;i<numOfFields;i++) reader.readByte():reader.read(),
    };
    return CartItem(
      productId: fields[0] as int,
      title: fields[1] as String,
      price: fields[2] as double,
      quantity: fields[3] as int,
      thumbnail:fields[4] as String ,

    );
  }
  @override
    void write(BinaryWriter writer,CartItem obj){
    writer
      ..writeByte(5)
      ..writeByte(0)..write(obj.productId)
      ..writeByte(1)..write(obj.title)
      ..writeByte(2)..write(obj.price)
      ..writeByte(3)..write(obj.quantity)
      ..writeByte(4)..write(obj.thumbnail);

  }
}
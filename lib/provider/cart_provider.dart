
 import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myproject/models/cart_model.dart';

final cartProvider = StateNotifierProvider<cartNotifier,Map<String,cartModel>>((ref){
  return cartNotifier();
 });

class cartNotifier extends StateNotifier<Map<String,cartModel>>{
   cartNotifier() : super({});


   void addProductToCart({
     required String productName,
     required int productPrice,
     required String categoryName,
     required List imageUrl,
     required int quantity,
     required String productId,
     required String productSize,
     required int discount,
     required String description,
     required int inStock,
                            }){
     if(state.containsKey(productId)){
    state = {
      ...state,
      productId: cartModel(
          productName:state[productId]!.productName,
          productPrice: state[productId]!.productPrice,
          categoryName: state[productId]!.categoryName,
          imageUrl:state[productId]!.imageUrl,
          quantity:state[productId]!.quantity +1,
          productId: state[productId]!.productId,
          productSize: state[productId]!.productSize,
          discount: state[productId]!.discount,
          description: state[productId]!.description,
          inStock: state[productId]!.inStock,),
     };
     }else{
       state ={
         ...state,
         productId:cartModel(
             productName: productName,
             productPrice: productPrice,
             categoryName: categoryName,
             imageUrl: imageUrl,
             quantity: quantity,
             productId: productId,
             productSize: productSize,
             discount: discount,
             description: description,
             inStock: inStock)
       };
     }

 }
 void removeItem(String productId){
     state.remove(productId);
     state={...state};
 }
 void incrementItem(String productId) {
   if (state.containsKey(productId)) {
     state[productId]!.quantity++;
   }
 }
   void decrementItem(String productId){
     if(state.containsKey(productId)){
       state[productId]!.quantity--;
     }
   }
   double calculateTotalAmount(){
     double totalAmount =0.0;
     state.forEach((productId,cartItem){
totalAmount += cartItem.quantity * cartItem.discount;
     });
     return totalAmount;

}
 Map<String,cartModel> get getCartItem => state;
}
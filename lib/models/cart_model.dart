class cartModel{

 final String productName;
 final int productPrice;
 final String categoryName;
 final List imageUrl;
  num quantity;
 final String productId;
 final String productSize;
 final int discount;
 final String description;
 final int inStock;

  cartModel({required this.productName,
   required this.productPrice,
   required this.categoryName,
   required this.imageUrl,
   required this.quantity,
   required this.productId,
   required this.productSize,
   required this.discount,
   required this.description,
   required this.inStock});



}
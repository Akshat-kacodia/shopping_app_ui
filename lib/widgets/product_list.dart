import 'package:flutter/material.dart';
import 'package:shop_app_flutter/global_variables.dart';
import 'package:shop_app_flutter/widgets/product_card.dart';
import 'package:shop_app_flutter/pages/product_details_page.dart';

class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  final List<String> filters = const ['All','Adidas','Puma','Sketchers'];
  late String selectedFilter ;//We cannot initialize a variable from an variable that has it self been initialized , that's why we have used the late key word and we will use initState , because that's the first thing that is called , so we will put this variable in that to initialize this
  
  @override
  void initState(){
    super.initState();
    selectedFilter = filters[0];
  }
  
  @override
  Widget build(BuildContext context) {
     const border = OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color.fromRGBO(225, 225, 225, 1)
                        ),
                        borderRadius: BorderRadius.horizontal(
                          left: Radius.circular(50)
                        )
                      );
    return SafeArea(
        child: Column(
          children: [
             Row(
              children: [
                 Padding(
                  padding:  EdgeInsets.all(20.0),
                  child: Text(
                    'Shoes\n Collection',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                const Expanded(//With the help of this widget ,we take as much space as available
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search',
                      prefixIcon: Icon(Icons.search),
                      border: border,
                      enabledBorder: border,//defines the border for the text field when it is enabled but not focused.
                      focusedBorder: border
                    ),
                  )
                ),
              ],
            ),
            Expanded(
              //By default the ListView builder takes the entire space on the screen , that's why we have wrapped it with an Expanded widget
              child: ListView.builder(
                  itemCount: filters.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context , index){
                    final filter = filters[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),//horizontal padding
                      child: GestureDetector(
                        onTap: (){
                          setState(() {
                            selectedFilter = filter;//on clicking a particular filter/chip , it will become the selectedfilter
                          });
                        },
                        child: Chip(
                          backgroundColor: selectedFilter == filter ? Theme.of(context).colorScheme.primary : Color.fromRGBO(245, 247, 249, 1),//if-else statement
                          side: const BorderSide(
                            color:  Color.fromRGBO(245, 247, 249, 1)
                          ),
                          label: Text(filter),//label is the content in the chip
                          labelStyle: const TextStyle(
                            fontSize: 16
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 15
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)
                          ),
                        ),
                      ),
                    );
                }
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context,index){
                  final product = products[index];
                  return GestureDetector(
                    onTap: (){
                      //Navigator is used for navigation
                      Navigator.of(context).push(MaterialPageRoute(builder: (context){
                        return ProductDetailsPage(product: product);
                      }
                      )
                    );
                    },
                    child: ProductCard(
                      title: product['title'] as String, 
                      price: product['price'] as double,
                      image : product['imageUrl'] as String, 
                      backgroundColor: index.isEven ? const Color.fromRGBO(216, 240, 253, 1) : const Color.fromRGBO(245, 247, 249, 1),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      );
  }
}
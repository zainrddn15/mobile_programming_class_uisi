import 'package:flutter/material.dart';
import 'package:week2_if5a/controller/recipeController.dart';
import 'package:week2_if5a/model/recipe.dart';
import 'package:week2_if5a/view/itembasket.dart';

class BasketScreen extends StatefulWidget {
  final RecipeController recipeController;
  const BasketScreen({super.key, required this.recipeController});

  @override
  State<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends State<BasketScreen> {
  List<Recipe> recipes = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    recipes = widget.recipeController.getAllrecipes();
  }
  
  @override
  Widget build(BuildContext context) {
      return Scaffold(
      appBar: AppBar(
        title: Text("My Basket"),
      ),
      body: ListView(
        shrinkWrap: true,
        children: widgetRecipe(recipes),
      ),
      // Center(
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceAround,
      //     children: [
      //       ElevatedButton(
      //         onPressed: (){
      //           Navigator.push(
      //             context, 
      //             MaterialPageRoute(builder: (context) => ItemBasket(1, 5))
      //           );
      //         }, 
      //         child: Text("Item 1")
      //       ),
      //       ElevatedButton(
      //         onPressed: (){
      //           Navigator.push(
      //             context, 
      //             MaterialPageRoute(builder: (context) => ItemBasket(2, 10))
      //           );
      //         }, 
      //         child: Text("Item 2")
      //       ),
      //     ],
      //   ),
      // ),
    );
  }

    List<Widget> widgetRecipe(List<Recipe> recipes) {
      List<Widget> list = [];
      for (var recipe in recipes) {
        list.add(
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: Offset(0, 3), // changes position of shadow
                  ),
                ]
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(recipe.name, 
                    style: TextStyle(fontSize: 24, color: Colors.black54),
                    textAlign: TextAlign.center),
                  ),
                  SizedBox(
                    height: 300,
                    child: Image.network(recipe.urlPhoto, height: 200, fit: BoxFit.fitWidth,)
                  ),
                Text(recipe.description,
                  style: TextStyle(fontSize: 16, color: Colors.black45),
                  textAlign: TextAlign.center,
                ),
                ],
              ),
            ),
          )
        );
      }
      return list;
  }

}
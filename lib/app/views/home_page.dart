import 'package:flutter/material.dart';
import 'package:money_converter/app/components/currency_fields.dart';
import 'package:money_converter/app/controllers/home_controller.dart';

class HomePage extends StatefulWidget {

  const HomePage({ super.key });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final TextEditingController fromField = TextEditingController();
  final TextEditingController toField = TextEditingController();
  late HomeController homeController;
@override
  void initState() {
    super.initState();

    homeController =  HomeController(fromField: fromField, toField: toField);

  }


   @override
   Widget build(BuildContext context) {
       return Scaffold(
           appBar: AppBar(backgroundColor: Color.fromARGB(255, 0, 104, 249),title: const Text('Currency exchanger',style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),),
           body: Center(
            child: SizedBox(
              child: Column(
                children: [
                  SizedBox(height: 80,),
                  SizedBox(
                    height: 250,
                    width: 250,
                    child: Image.asset('assets/logos/exlog.png'),
                  ),
                  CurrencyFields(
                    controller: fromField,
                    items: homeController.currencies,
                    selectedValue: homeController.fromCurrency,
                    onChanged: (currency){
                      setState(() {
                      homeController.fromCurrency = currency!;
                      });
                    },
                  ),
                  CurrencyFields(
                    controller: toField,
                    items: homeController.currencies,
                    selectedValue: homeController.toCurrency,
                    onChanged: (currency){
                      setState(() {
                      homeController.toCurrency = currency!;  
                      });
                    },
                  ),
                  SizedBox(height: 70,),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white
                    ),
                    onPressed: (){
                      homeController.converter();
                    }, 
                    child: Text('Converter Moeda', style: TextStyle(color: Color(0xff0878FE)),),
                    )
                ],
              ),
            ),
           )
       );
  }
}
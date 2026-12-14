// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';

import 'package:money_converter/app/models/currency_model.dart';

class HomeController {
  final TextEditingController fromField;
  final TextEditingController toField;
  late List<CurrencyModel> currencies;
   late CurrencyModel fromCurrency;
   late CurrencyModel toCurrency;

  HomeController({required this.fromField,required this.toField}){
    currencies = CurrencyModel.getCurrencies();
    fromCurrency = currencies[0];
    toCurrency = currencies[1];
  }
  

  
void converter(){
  double fromFieldText = double.tryParse(fromField.text) ?? 1.0;
  double result = 1.0;
if(fromCurrency != null && toCurrency != null){
  if(toCurrency.name == 'Real'){result = fromFieldText*fromCurrency.real;}
  else if (toCurrency.name == 'Dolar'){ result = fromFieldText*fromCurrency.dolar;}
  else if (toCurrency.name == 'Euro'){ result = fromFieldText*fromCurrency.euro;} 
  else if (toCurrency.name == 'Bitcoin'){ result = fromFieldText*fromCurrency.bitcoin;} 
  else if (toCurrency.name == 'Metical'){ result = fromFieldText*fromCurrency.metical;} 

  toField.text = result.toStringAsFixed(2);}
}

}

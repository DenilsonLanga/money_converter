// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:money_converter/app/models/currency_model.dart';

class CurrencyFields extends StatefulWidget {

final TextEditingController controller;
final void Function(CurrencyModel?)? onChanged;
final List<CurrencyModel> items;
final CurrencyModel selectedValue;

  const CurrencyFields({
    Key? key,
    required this.controller,
    this.onChanged,
    required this.items,
    required this.selectedValue,
  }) : super(key: key);


  @override
  State<CurrencyFields> createState() => _CurrencyFieldsState();
}

class _CurrencyFieldsState extends State<CurrencyFields> {

//final items = CurrencyModel.getCurrencies();

@override
  void initState() {
    super.initState();
  }

   @override
   Widget build(BuildContext context) {
       return Padding(
                  padding: EdgeInsets.all(20),
                  //width: MediaQuery.of(context).size.width,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 1,
                        child:Padding(
                          padding: const EdgeInsets.only(top: 0.0),
                          child: DropdownButton<CurrencyModel>(
                            isExpanded: true,
                            icon: Icon(Icons.currency_exchange,color: Colors.white,size: 17,),
                            hint: Text('Moeda'),
                            value: widget.selectedValue,
                            items: widget.items.map((e) => DropdownMenuItem(value: e, child: Text(e.name)),).toList(),
                              onChanged: widget.onChanged
                              ),
                        ) ),
                        SizedBox(width: 10,),
                      Expanded(
                        flex: 2,
                        child: TextField(
                          controller: widget.controller,
                          decoration: InputDecoration(),
                      ))
                    ],
                  ),
                );
  }
}
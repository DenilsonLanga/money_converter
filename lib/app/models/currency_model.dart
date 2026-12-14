
class CurrencyModel {
  final String name;
  final double metical;
  final double real;
  final double dolar;
  final double euro;
  final double bitcoin;

  CurrencyModel( {required this.name, required this.metical, required this.real, required this.dolar, required this.euro, required this.bitcoin});

  static List<CurrencyModel> getCurrencies(){
    return <CurrencyModel>[
      CurrencyModel(name: 'Metical', real: 0.088, dolar: 0.0157, euro: 0.0138, bitcoin:0.00000014 , metical: 1.0),
      CurrencyModel(name: 'Real', real: 1.0, dolar: .18, euro: .15, bitcoin: .000016, metical: 11.31),
      CurrencyModel(name: 'Dolar', real: 5.65, dolar: 1.0, euro: .85, bitcoin: .000088, metical: 63.68),
      CurrencyModel(name: 'Euro', real: 6.62, dolar: 1.17, euro: 1.0, bitcoin: .00010, metical: 72.45),
      CurrencyModel(name: 'Bitcoin', real: 64116.51, dolar: 11351.30, euro: 9689.54, bitcoin: 1.0, metical: 6756301.19),
    ];
  }

}
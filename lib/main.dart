import 'package:counter/Style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(context) {
    return MaterialApp(
      title: "Sum App",
      home: MyHomePage(),
    );
  }
}


class MyHomePage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return MyHomePageUI();
  }
}

class MyHomePageUI extends State<MyHomePage> {


  Map<String, double> FormValue={"Num1": 0, "Num2": 0, "Num3": 0  };
  double SUM = 0;

  @override
  Widget build( context) {

    MyInputOnChange(inputKey, inputValue){
      setState(() {
        FormValue.update(inputKey, (value) => double.parse(inputValue));
      });
    }

    AddAllNumber(){
      setState(() {
        SUM = FormValue["Num1"]!+FormValue["Num2"]!+FormValue["Num3"]!;
      });

      print(SUM);
    }

/*
    AddAllNumber(){

      double num1 = double.tryParse(FormValue["Num1"]!) ?? 0;
      double num2 = double.tryParse(FormValue["Num2"]!) ?? 0;
      double num3 = double.tryParse(FormValue["Num3"]!) ?? 0;

      SUM = num1 + num2 + num3;

      print(SUM);
    }

 */

    return Scaffold(
      appBar: AppBar(title: Text("Add"),),
      body: Padding(
        padding: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(SUM.toString(), style: HeadTextStyle(),),
            SizedBox(height: 20,),

            TextFormField(onChanged: (value){
              MyInputOnChange("Num1", value);
            }, decoration: AppInputStyle("First Number"),),
            SizedBox(height: 20,),

            TextFormField(onChanged: (value){
              MyInputOnChange("Num2", value);
            }, decoration: AppInputStyle("Second Number"),),
            SizedBox(height: 20,),

            TextFormField(onChanged: (value){
              MyInputOnChange("Num3", value);
            }, decoration: AppInputStyle("Third Number"),),
            SizedBox(height: 20,),
            Container(
              width: double.infinity,
                child: ElevatedButton(
                  child: Text("Add"),
                  style: AppButtonStyle(),
                  onPressed: AddAllNumber,
            ))
          ],
        )
      ),
    );
  }
  
}
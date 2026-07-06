import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class homepage extends StatefulWidget {
  const homepage({super.key});

  @override
  State<homepage> createState() => _homepageState();
}

class _homepageState extends State<homepage> {
  double bmi = 0;
  String result = "";
  var wtcontroller = TextEditingController();
  var ftcontroller = TextEditingController();

  String selectedGender = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyanAccent,

        title: Text(
          "BMI calculator",
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    "BMI",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(width: 10),
                  Text(
                    "Select your gender",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
              Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: selectedGender == "Male"
                              ? Colors.blue
                              : Colors.grey.shade300,
                          foregroundColor: selectedGender == "Male"
                              ? Colors.white
                              : Colors.black,
                        ),

                        onPressed: () {
                          setState(() {
                            selectedGender = "Male";
                          });
                        },
                        child: const Text(" ♂ Male"),
                      ),
                    ),
                    SizedBox(width: 7),
                    Text("|"),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: selectedGender == "Female"
                              ? Colors.blue
                              : Colors.grey.shade300,
                          foregroundColor: selectedGender == "Female"
                              ? Colors.white
                              : Colors.black,
                        ),

                        onPressed: () {
                          setState(() {
                            selectedGender = "Female";
                          });
                        },
                        child: const Text("♀ Female"),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Weight", style: TextStyle(fontSize: 20)),
                    SizedBox(height: 10),
                    TextField(
                      controller: wtcontroller,
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),

                      decoration: InputDecoration(
                        hintText: 'Enter your weight in kg',
                        hintStyle: TextStyle(color: Colors.blueGrey),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Height", style: TextStyle(fontSize: 20)),
                    SizedBox(height: 10),
                    TextField(
                      controller: ftcontroller,
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),

                      decoration: InputDecoration(
                        hintText: 'Enter your height in cm',
                        hintStyle: TextStyle(color: Colors.blueGrey),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                child: ElevatedButton(
                  onPressed: () {
                    if (wtcontroller.text.isEmpty ||
                        ftcontroller.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: Colors.red,
                          content: Text("Please enter weight and height"),
                        ),
                      );
                      return;
                    }
                    setState(() {
                      double wt = double.parse(wtcontroller.text);
                      double ht = double.parse(ftcontroller.text);

                      ht = ht / 100;
                      bmi = wt / (ht * ht);
                      if (bmi < 18.5) {
                        result = "Underweight";
                      } else if (bmi < 25) {
                        result = "Normal";
                      } else if (bmi < 30) {
                        result = "Overweight";
                      } else {
                        result = "Obese";
                      }
                    });
                  },
                  child: Text("Calculate BMI"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
                height: 250,
                width: 250,
                child: SfRadialGauge(
                  axes: [
                    RadialAxis(
                      minimum: 10,
                      maximum: 40,
                      showTicks: false,
                      showLabels: true,

                      ranges: [
                        GaugeRange(
                          startValue: 10,
                          endValue: 18.5,
                          color: Colors.blue,
                        ),
                        GaugeRange(
                          startValue: 18.5,
                          endValue: 25,
                          color: Colors.green,
                        ),
                        GaugeRange(
                          startValue: 25,
                          endValue: 30,
                          color: Colors.orange,
                        ),
                        GaugeRange(
                          startValue: 30,
                          endValue: 40,
                          color: Colors.red,
                        ),
                      ],

                      pointers: [NeedlePointer(value: bmi)],

                      annotations: [
                        GaugeAnnotation(
                          angle: 90,
                          positionFactor: 0.5,
                          widget: Text(
                            bmi.toStringAsFixed(1),
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),

              Text(
                result,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 5),

              Text(
                "BMI: ${bmi.toStringAsFixed(1)}",
                style: TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

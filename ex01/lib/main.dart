import 'package:flutter/material.dart';

void main() {
	runApp(const MainApp());
}

class MainApp extends StatelessWidget {
	const MainApp({super.key});

	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			title: 'My first button',
			home: Scaffold(
				body: const MyFirstButton(),
			),
		);
	}
}

class MyFirstButton extends StatefulWidget {
	const MyFirstButton({super.key});

	@override
	State<MyFirstButton> createState() => _MyFirstButtonState();
}

class _MyFirstButtonState extends State<MyFirstButton> {
	bool isON = false;

	@override
	Widget build(BuildContext context) {
		return Center(
					child: Column(
						mainAxisSize: MainAxisSize.min,
						children: <Widget>[
							Text(
								isON == true ? 'A simple text' : 'Hello World',
								style: isON == true ? TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: primaryBackColor) : TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: primaryCorporativeColor)),
							const SizedBox(height: 21),
							ElevatedButton(
								onPressed: () {
									debugPrint('Button pressed');
									setState(()	{
										isON = !isON;
									});
								},
								style: ElevatedButton.styleFrom(
									backgroundColor: isON == true ? primaryCorporativeColor : primaryBackColor,
									textStyle: TextStyle(fontWeight: FontWeight.bold),
								),
								child: Text('Press me', style: TextStyle(fontWeight: FontWeight.bold, color: isON == true ? secundaryCorporativeColor : secundaryBackColor)),
					),
				],
			),
		);
	}
}

/*  STYLES  */

const Color primaryCorporativeColor = Color(0xFF4B1F30);
const Color secundaryCorporativeColor = Color(0xFF80776F);
const Color primaryBackColor = Color(0xFF2E2F3A);
const Color secundaryBackColor = Color(0xFFFFE3E2);

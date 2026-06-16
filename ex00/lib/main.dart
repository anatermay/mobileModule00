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
				backgroundColor: secundaryBackColor,
				body: Center(
					child: Column(
						mainAxisSize: MainAxisSize.min,
						children: [
							Text('Hello World', style: TextStyle(fontSize: 24, color: primaryCorporativeColor)),
							const SizedBox(height: 21),
							ElevatedButton(
								onPressed: () {
									debugPrint('Button pressed');
								},
								style: ElevatedButton.styleFrom(
									backgroundColor: primaryBackColor,
								),
								child: Text('Press me', style: TextStyle(color: secundaryBackColor)),
							),
						],
					),
				),
			),
		);
	}
}

/*  STYLES  */

const Color primaryCorporativeColor = Color(0xFF4B1F30);
const Color secundaryCorporativeColor = Color(0xFF80776F);
const Color primaryBackColor = Color(0xFF2E2F3A);
const Color secundaryBackColor = Color(0xFFFFE3E2);

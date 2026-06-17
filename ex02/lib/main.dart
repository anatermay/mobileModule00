import 'package:flutter/material.dart';

/*  STYLES  */

const Color primaryCorporativeColor = Color(0xFF4B1F30);
const Color secundaryCorporativeColor = Color(0xFF80776F);
const Color primaryBackColor = Color(0xFF2E2F3A);
const Color secundaryBackColor = Color(0xFFFFE3E2);

void main() {
	runApp(const MyApp());
}

class MyApp extends StatelessWidget {
	const MyApp({super.key});

	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			title: 'Calculator',
			debugShowCheckedModeBanner: false,
			theme: ThemeData.dark().copyWith(
				primaryColor: primaryBackColor,
				scaffoldBackgroundColor: secundaryBackColor, 
			),
			
			home: const CalculatorScreen(),
		);
	}
}

// Nuestra calculadora tiene memoria (aunque por ahora solo para imprimir en consola).
class CalculatorScreen extends StatefulWidget {
	const CalculatorScreen({super.key});

	@override
	State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
	final String _expression = "0";
	final String _result = "0";

	void _onButtonPressed(String value) {
		debugPrint('Button Pressed :$value');
	}

	Widget  _addDivider() {
		return Divider(
			color: secundaryCorporativeColor.withValues(alpha: 0.45),
			thickness: 2,
			height: 18,
		);
	}

	Widget  _addScreen(String text, bool bold) {
		return FractionallySizedBox(
			widthFactor: 0.9,
			child: Container(
				padding: const EdgeInsets.all(9),
				decoration: BoxDecoration(
				color: primaryCorporativeColor,
				borderRadius: BorderRadius.circular(12),
				border: Border.all(
					color: secundaryCorporativeColor.withValues(alpha: 0.4),
					width: 2,
				),
				boxShadow: [
					BoxShadow(
					color: Colors.black.withValues(alpha: 0.4),
					offset: const Offset(0, 0),
					blurRadius: 12,
					spreadRadius: 2,
					),
				],
				),
				child: Column(
				crossAxisAlignment: CrossAxisAlignment.end,
				children: [Text(text, style: TextStyle(fontWeight: bold == true ? FontWeight.bold : FontWeight.normal))],
				),
			),
		);
	}

	Widget _buildButton(String text, 
										 {Color? color, 
											Color textColor = primaryCorporativeColor, 
											int flex = 1,
											bool isLandscape = false}) {
		if (text.isEmpty) { return Expanded(flex: flex, child: const SizedBox.shrink());  }

		return Expanded(
			flex: flex,
			child: Padding(
				padding: EdgeInsets.all(isLandscape ? 2.0 : 6.0),
				child: ElevatedButton(
					style: ElevatedButton.styleFrom(
						backgroundColor: color ?? secundaryBackColor,
						foregroundColor: textColor,
						minimumSize: const Size(0, 0),
						shape: RoundedRectangleBorder(
							borderRadius: BorderRadius.circular(3),
						),
						padding: EdgeInsets.zero,
						elevation: 3,
					),
					onPressed: () => _onButtonPressed(text),
					child: Text(
						text,
						style: TextStyle(
							fontSize: isLandscape ? 20 : 24,
							fontWeight: FontWeight.bold,
						),
					),
				),
			),
		);
	}

	@override
	Widget build(BuildContext context) {
		final bool isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

		return Scaffold(
			appBar: AppBar(
				title: const Text(
					"Calculator",
					style: TextStyle(fontWeight: FontWeight.bold, color: secundaryBackColor),
				),
				backgroundColor: primaryBackColor,
				elevation: 0,
			),
			body: SafeArea(
				child: Column(
							mainAxisAlignment: MainAxisAlignment.spaceAround,
							children: [
								SizedBox(height: 27),
								_addScreen(_expression, false),
								_addDivider(),
								_addScreen(_result, true),
								SizedBox(height: 27,),

						Expanded(
							flex: 2,
							child: Container(
								padding: const EdgeInsets.fromLTRB(8, 8, 8, 16),
								color: primaryBackColor,
								child: Column(
									children: [
										
										Expanded(
											child: Row(
												crossAxisAlignment: CrossAxisAlignment.stretch,
												children: [
												_buildButton("7", isLandscape: isLandscape),
												_buildButton("8", isLandscape: isLandscape),
												_buildButton("9", isLandscape: isLandscape),
												_buildButton("AC", color: secundaryCorporativeColor, isLandscape: isLandscape),
												_buildButton("C", color: secundaryCorporativeColor, isLandscape: isLandscape),
											]),
										),
										
										// Fila 3: Números 4, 5, 6 y resta.
										Expanded(
											child: Row(
												crossAxisAlignment: CrossAxisAlignment.stretch,
												children: [
												_buildButton("4", isLandscape: isLandscape),
												_buildButton("5", isLandscape: isLandscape),
												_buildButton("6", isLandscape: isLandscape),
												_buildButton("/", color: secundaryCorporativeColor , textColor: primaryBackColor, isLandscape: isLandscape),
												_buildButton("*", color: secundaryCorporativeColor , textColor: primaryBackColor, isLandscape: isLandscape),
											]),
										),
										
										Expanded(
											child: Row(
												crossAxisAlignment: CrossAxisAlignment.stretch,
												children: [
												_buildButton("1", isLandscape: isLandscape),
												_buildButton("2", isLandscape: isLandscape),
												_buildButton("3", isLandscape: isLandscape),
												_buildButton("+", color: secundaryCorporativeColor , textColor: primaryBackColor, isLandscape: isLandscape),
												_buildButton("-", color: secundaryCorporativeColor , textColor: primaryBackColor, isLandscape: isLandscape),
											]),
										),
										
										Expanded(
											child: Row(
												crossAxisAlignment: CrossAxisAlignment.stretch,
												children: [
												_buildButton("0", isLandscape: isLandscape),
												_buildButton(".", isLandscape: isLandscape),
												_buildButton("00", isLandscape: isLandscape),
												_buildButton("=", color: primaryCorporativeColor, textColor: secundaryCorporativeColor, isLandscape: isLandscape, flex: 2),
											]),
										),
									],
								),
							),
						),
					],
				),
			),
			);
	}
}

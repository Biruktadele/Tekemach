import 'package:flutter/material.dart';
import 'package:tekemach/features/home/presentation/widget/card.dart';

class ListMembersPage extends StatelessWidget {
	const ListMembersPage({super.key});

	@override
	Widget build(BuildContext context) {
		// Example: 5 cards, you can replace with your real data
		return Scaffold(
			appBar: AppBar(title: const Text('Members List')),
			body: ListView.separated(
				padding: const EdgeInsets.all(16),
				itemCount: 40,
				separatorBuilder: (context, index) => const SizedBox(height: 5),
				itemBuilder: (context, index) => const CustomCard(),
			),
		);
	}
}

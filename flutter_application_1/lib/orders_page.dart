import 'package:flutter/material.dart';

class OrdersPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("سفارشات من"),
          bottom: TabBar(
            tabs: [
              Tab(text: "در حال پردازش"),
              Tab(text: "ارسال شده"),
              Tab(text: "تحویل شده"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildOrderList(["سفارش #1001", "سفارش #1002"]),
            _buildOrderList(["سفارش #999", "سفارش #998"]),
            _buildOrderList(["سفارش #500", "سفارش #501"]),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderList(List<String> orders) {
    return ListView.builder(
      itemCount: orders.length,
      itemBuilder: (context, index) {
        return Card(
          margin: EdgeInsets.all(10),
          child: ListTile(
            title: Text(orders[index]),
            subtitle: Text("مبلغ: \$200"),
            trailing: Icon(Icons.arrow_forward),
          ),
        );
      },
    );
  }
}

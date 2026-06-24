import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ManageProductsPage extends StatefulWidget {
  @override
  State<ManageProductsPage> createState() => _ManageProductsPageState();
}

class _ManageProductsPageState extends State<ManageProductsPage> {
  List<dynamic> products = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      final response = await http.get(
        Uri.parse('https://fakestoreapi.com/products'),
      );
      if (response.statusCode == 200) {
        setState(() {
          products = json.decode(response.body);
          isLoading = false;
        });
      }
    } catch (e) {
      print('خطا: $e');
      setState(() => isLoading = false);
    }
  }

  void _addProduct() {
    TextEditingController titleController = TextEditingController();
    TextEditingController priceController = TextEditingController();
    TextEditingController categoryController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("افزودن محصول جدید"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "نام محصول"),
            ),
            TextField(
              controller: priceController,
              decoration: InputDecoration(labelText: "قیمت"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: categoryController,
              decoration: InputDecoration(labelText: "دسته‌بندی"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("لغو"),
          ),
          ElevatedButton(
            onPressed: () async {
              setState(() {
                products.add({
                  "id": products.length + 1,
                  "title": titleController.text,
                  "price": priceController.text,
                  "category": categoryController.text,
                  "image": "https://fakestoreapi.com/img/placeholder.jpg",
                });
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("محصول اضافه شد")));
            },
            child: Text("ذخیره"),
          ),
        ],
      ),
    );
  }

  void _editProduct(int index) {
    TextEditingController titleController = TextEditingController(
      text: products[index]['title'],
    );
    TextEditingController priceController = TextEditingController(
      text: products[index]['price'].toString(),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("ویرایش محصول"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "نام محصول"),
            ),
            TextField(
              controller: priceController,
              decoration: InputDecoration(labelText: "قیمت"),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("لغو"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                products[index]['title'] = titleController.text;
                products[index]['price'] = priceController.text;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("محصول ویرایش شد")));
            },
            child: Text("ذخیره"),
          ),
        ],
      ),
    );
  }

  void _deleteProduct(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("حذف محصول"),
        content: Text("آیا از حذف '${products[index]['title']}' مطمئن هستید؟"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("خیر"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                products.removeAt(index);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("محصول حذف شد")));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text("بله، حذف کن"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("مدیریت محصولات"),
        backgroundColor: Colors.red.shade700,
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: _addProduct,
        backgroundColor: Colors.green,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: Image.network(
                      products[index]['image'] ?? '',
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Icon(Icons.image),
                    ),
                    title: Text(products[index]['title'] ?? ''),
                    subtitle: Text(
                      "قیمت: \$${products[index]['price']} - دسته: ${products[index]['category']}",
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _editProduct(index),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteProduct(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

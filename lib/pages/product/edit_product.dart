import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/blocs/Product/update/product_update_bloc.dart';
import 'package:test_app/blocs/Product/update/product_update_event.dart';
import 'package:test_app/blocs/Product/update/product_update_state.dart';
import 'package:test_app/models/request/product_request.dart';
import 'package:test_app/models/response/product_model.dart';

class EditProduct extends StatefulWidget {
  final ProductModel product;

  const EditProduct({super.key, required this.product});

  @override
  State<EditProduct> createState() => _EditProductState();
}

class _EditProductState extends State<EditProduct> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _imageController = TextEditingController();
  final TextEditingController _stockController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String _selectedCategory = 'cake';
  bool _hasDiscount = false;

  final List<String> _categories = ['cake', 'donut', 'pastry'];

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.product.name ?? '';

    String price = widget.product.price ?? '';
    if (price.endsWith('.00')) {
      price = price.substring(0, price.length - 3);
    }
    _priceController.text = price;

    _descriptionController.text = widget.product.description ?? '';
    _imageController.text = widget.product.image ?? '';

    String stock = widget.product.stock?.toString() ?? '';
    if (stock.endsWith('.0')) {
      stock = stock.substring(0, stock.length - 2);
    }
    _stockController.text = stock;

    _selectedCategory = widget.product.category ?? 'cake';
    _hasDiscount =
        (widget.product.discount == '1' || widget.product.discount == 'true');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _imageController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Product'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: BlocListener<ProductUpdateBloc, ProductUpdateState>(
        listener: (context, state) {
          if (state is ProductUpdateSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
            Future.delayed(Duration(milliseconds: 500), () {
              Navigator.pop(context, true);
            });
          } else if (state is ProductUpdateError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: ${state.message}'),
                backgroundColor: Colors.red,
                duration: Duration(seconds: 3),
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.brown[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.brown[200]!),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.brown),
                        SizedBox(width: 12),
                        Text(
                          'Editing Product ID: ${widget.product.id}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.brown[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Nama Produk',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.shopping_bag),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'msukin nama produk';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _priceController,
                    decoration: InputDecoration(
                      labelText: 'Harga (Rp)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.attach_money),
                      hintText: 'Masukkan harga',
                    ),
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'msukin harga';
                      }
                      if (double.tryParse(value) == null) {
                        return 'msukin angka yang valid';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: InputDecoration(
                      labelText: 'Deskripsi',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.description),
                    ),
                    maxLines: 3,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'msukin deskripsi';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _imageController,
                    decoration: InputDecoration(
                      labelText: 'Image URL',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.image),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'msukin image URL';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _stockController,
                    decoration: InputDecoration(
                      labelText: 'Stock',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.inventory),
                      hintText: 'Masukkan jumlah stok',
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'msukin jumlah stok';
                      }
                      if (int.tryParse(value) == null) {
                        return 'msukin angka yang valid';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _selectedCategory,
                    decoration: InputDecoration(
                      labelText: 'Category',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.category),
                    ),
                    items:
                        _categories.map((String category) {
                          return DropdownMenuItem<String>(
                            value: category,
                            child: Text(category.toUpperCase()),
                          );
                        }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedCategory = newValue!;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Pilih kategori';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(Icons.local_offer, color: Colors.brown),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Produk sedang diskon',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Switch(
                            value: _hasDiscount,
                            onChanged: (bool value) {
                              setState(() {
                                _hasDiscount = value;
                              });
                            },
                            activeColor: Colors.brown,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  BlocBuilder<ProductUpdateBloc, ProductUpdateState>(
                    builder: (context, state) {
                      return SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed:
                              state is ProductUpdateLoading
                                  ? null
                                  : () {
                                    if (_formKey.currentState!.validate()) {
                                      final productRequest = ProductRequest(
                                        name: _nameController.text,
                                        price: _priceController.text,
                                        description:
                                            _descriptionController.text,
                                        image: _imageController.text,
                                        stock: _stockController.text,
                                        category: _selectedCategory,
                                        discount: _hasDiscount ? '1' : '0',
                                      );
                                      context.read<ProductUpdateBloc>().add(
                                        UpdateProduct(
                                          widget.product.id.toString(),
                                          productRequest,
                                        ),
                                      );
                                    }
                                  },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 16),
                          ),
                          child:
                              state is ProductUpdateLoading
                                  ? CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                  : Text(
                                    'Update Product',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

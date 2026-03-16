import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import '../database/database_helper.dart';
import '../models/contact.dart';

class ContactProvider with ChangeNotifier {

  List<Contact> _contacts = [];

  List<Contact> get contacts => _contacts;

  /// โหลดข้อมูล
  Future<void> loadContacts() async {

    final db = await DatabaseHelper.instance.database;

    final data = await db.query("contacts");

    _contacts = data.map((e) => Contact.fromMap(e)).toList();

    notifyListeners();

  }

  /// เพิ่มข้อมูล
  Future<void> addContact(Contact contact) async {

    final db = await DatabaseHelper.instance.database;

    await db.insert(
      "contacts",
      contact.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    await loadContacts();

  }

  /// แก้ไข
  Future<void> updateContact(Contact contact) async {

    final db = await DatabaseHelper.instance.database;

    await db.update(
      "contacts",
      contact.toMap(),
      where: "id=?",
      whereArgs: [contact.id],
    );

    await loadContacts();

  }

  /// ลบ
  Future<void> deleteContact(int id) async {

    final db = await DatabaseHelper.instance.database;

    await db.delete(
      "contacts",
      where: "id=?",
      whereArgs: [id],
    );

    await loadContacts();

  }

}
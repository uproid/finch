import 'package:finch/mysql.dart';

class Mysql1752853991064Migration extends DartMigration {
  @override
  MigrationTarget get target => MigrationTarget.mysql;

  Mysql1752853991064Migration() : super('1752853991064_migration.sql');

  @override
  void up() {
    addSql('''
      INSERT INTO users (name, email) VALUES 
      ('Alice Johnson', 'alice@example.com'),
      ('Bob Smith', 'bob@example.com'),
      ('Charlie Brown', 'charlie@example.com');
      ''');
    
    addSql('''
      INSERT INTO products (name, price, stock) VALUES
      ('Laptop', 999.99, 10),
      ('Smartphone', 499.50, 20),
      ('Headphones', 89.99, 50),
      ('Keyboard', 45.00, 30);
      ''');

    addSql('''
      INSERT INTO orders (user_id)
      SELECT id FROM users;
      ''');
  }

  @override
  void down() {
    addSql('DELETE FROM orders;');
    addSql('DELETE FROM products;');
    addSql('DELETE FROM users;');
  }
}

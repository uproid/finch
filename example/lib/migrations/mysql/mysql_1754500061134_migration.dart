import 'package:finch/mysql.dart';

class Mysql1754500061134Migration extends DartMigration {
  @override
  MigrationTarget get target => MigrationTarget.mysql;

  Mysql1754500061134Migration() : super('1754500061134_migration.sql');

  @override
  void up() {
    addSql('''
      CREATE TABLE IF NOT EXISTS `books` (
        `id` INT AUTO_INCREMENT PRIMARY KEY,
        `title` VARCHAR(255) NOT NULL,
        `author` VARCHAR(255) NOT NULL,
        `published_date` DATE NOT NULL
      );
      ''');
      
    addSql('''
      INSERT INTO `books` (`title`, `author`, `published_date`) VALUES ('New Book', 'Author Name', '2025-08-06'),
      ('Another Book', 'Another Author', '2025-08-07'),
      ('Sample Book', 'Sample Author', '2025-08-08'),
      ('Test Book', 'Test Author', '2025-08-09'),
      ('Example Book', 'Example Author', '2025-08-10'),
      ('Demo Book', 'Demo Author', '2025-08-11'),
      ('Book Title', 'Book Author', '2025-08-12'),
      ('Book Example', 'Book Example Author', '2025-08-13'),
      ('Book Test', 'Book Test Author', '2025-08-14'),
      ('Book Sample', 'Book Sample Author', '2025-08-15'),
      ('Book Demo', 'Book Demo Author', '2025-08-16'),
      ('Book New', 'Book New Author', '2025-08-17'),
      ('Book Old', 'Book Old Author', '2025-08-18'),
      ('Book Recent', 'Book Recent Author', '2025-08-19'),
      ('Book Future', 'Book Future Author', '2025-08-20'),
      ('Book Past', 'Book Past Author', '2025-08-21'),
      ('Book Classic', 'Book Classic Author', '2025-08-22'),
      ('Book Modern', 'Book Modern Author', '2025-08-23'),
      ('Book Ancient', 'Book Ancient Author', '2025-08-24'),
      ('Book Contemporary', 'Book Contemporary Author', '2025-08-25'),
      ('Book Historical', 'Book Historical Author', '2025-08-26'),
      ('Book Fiction', 'Book Fiction Author', '2025-08-27'),
      ('Book Non-Fiction', 'Book Non-Fiction Author', '2025-08-28'),
      ('Book Biography', 'Book Biography Author', '2025-08-29'),
      ('Book Autobiography', 'Book Autobiography Author', '2025-08-30'),
      ('Book Science Fiction', 'Book Science Fiction Author', '2025-08-31'),
      ('Book Fantasy', 'Book Fantasy Author', '2025-09-01'),
      ('Book Mystery', 'Book Mystery Author', '2025-09-02'),
      ('Book Thriller', 'Book Thriller Author', '2025-09-03'),
      ('Book Romance', 'Book Romance Author', '2025-09-04'),
      ('Book Horror', 'Book Horror Author', '2025-09-05'),
      ('Book Adventure', 'Book Adventure Author', '2025-09-06'),
      ('Book Comedy', 'Book Comedy Author', '2025-09-07'),
      ('Book Drama', 'Book Drama Author', '2025-09-08'),
      ('Book Poetry', 'Book Poetry Author', '2025-09-09'),
      ('Book Short Stories', 'Book Short Stories Author', '2025-09-10'),
      ('Book Essays', 'Book Essays Author', '2025-09-11'),
      ('Book Anthology', 'Book Anthology Author', '2025-09-12'),
      ('Book Collection', 'Book Collection Author', '2025-09-13'),
      ('Book Series', 'Book Series Author', '2025-09-14'),
      ('Book Volume', 'Book Volume Author', '2025-09-15'),
      ('Book Edition', 'Book Edition Author', '2025-09-16'),
      ('Book Print', 'Book Print Author', '2025-09-17'),
      ('Book Digital', 'Book Digital Author', '2025-09-18'),
      ('Book Audio', 'Book Audio Author', '2025-09-19'),
      ('Book E-book', 'Book E-book Author', '2025-09-20'),
      ('Book Hardcover', 'Book Hardcover Author', '2025-09-21'),
      ('Book Paperback', 'Book Paperback Author', '2025-09-22'),
      ('Book Illustrated', 'Book Illustrated Author', '2025-09-23'),
      ('Book Graphic Novel', 'Book Graphic Novel Author', '2025-09-24'),
      ('Book Comic Book', 'Book Comic Book Author', '2025-09-25'),
      ('Book Manga', 'Book Manga Author', '2025-09-26'),
      ('Book Children\\'s Book', 'Book Children\\'s Book Author', '2025-09-27'),
      ('Book Young Adult Book', 'Book Young Adult Book Author', '2025-09-28');
      ''');
  }

  @override
  void down() {
    addSql('DROP TABLE IF EXISTS `books`;');
  }
}

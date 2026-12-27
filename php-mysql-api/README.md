# PHP & MySQL Student API

RESTful JSON API built with PHP (`strict_types`, PDO) and MySQL, paired with a frontend interface for listing and registering students.

## Endpoints

* `GET /api/alunos.php` — Retrieves all registered students ordered by most recent.
* `POST /api/alunos.php` — Validates JSON input (`nome`, `email`) and inserts a new record using prepared statements.

## Quick Start

1. Import `schema.sql` into MySQL.
2. Configure database credentials in `config/db.php` (or via `DB_USER` and `DB_PASS` environment variables).
3. Run the local PHP server inside `public/`:
   `php -S localhost:8000`

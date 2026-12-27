# IEFP Web Programming — Jovem + Digital (350h)

A curated collection of web development, backend API, and relational database modeling projects completed during the 350-hour **Jovem + Digital** Web Programming program.

## Repository Structure

* **`php-mysql-api/`** — RESTful JSON API built with PHP (`strict_types`, PDO) and MySQL, supporting student listing (`GET`) and validated record creation (`POST`) with a frontend interface and database schema.
* **`techpulse-semantic-web/`** — Semantic HTML5 and CSS3 technology news portal (*TechPulse Portugal*) focused on document structure, accessibility (skip links, landmarks), and clean styling.
* **`festivityhub-website/`** — Multi-page responsive event platform (*FestivityHub*) built with HTML5, CSS3, and vanilla JavaScript.
* **`sql-database-modeling/`** — Conceptual database modeling and SQL scripts covering schema creation and queries (hotel management, football league, and relational exercises).

## Running the PHP & MySQL API Locally

1. Import `php-mysql-api/schema.sql` into your local MySQL server.
2. Set your database credentials (defaults to `root` with an empty password in `config/db.php`, or override via `DB_USER` and `DB_PASS` environment variables).
3. Start PHP's built-in server from the `php-mysql-api/public` directory:

```bash
cd php-mysql-api/public
php -S localhost:8000
```

4. Open `http://localhost:8000` in your browser.

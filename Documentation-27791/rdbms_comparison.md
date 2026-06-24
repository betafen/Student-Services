# RDBMS Comparison — Student Services Management System

## Purpose

Before building the database for the Student Services Management System,
three relational database management systems (RDBMS) were compared to
determine the best fit for this project, based on performance,
scalability, cost, ease of use, and compatibility with the system
requirements described in the assessment brief.

## Comparison Table

| Feature                | MySQL                                          | PostgreSQL                          | MariaDB                               |
|------------------------|------------------------------------------------|-------------------------------------|---------------------------------------|
| Performance            | Fast for read-heavy workloads                  | Excellent for complex queries       | Similar to MySQL, slightly faster     |
| Scalability            | Good for small/medium systems                  | Excellent, handles large datasets   | Good for small/medium systems         |
| Cost                   | Free, open source                              | Free, open source                   | Free, open source                     |
| Ease of Use            | Very beginner-friendly                         | Steeper learning curve              | Very beginner-friendly                |
| Compatibility          | Works with PHP, Java, Python, Node.js          | Works with all major languages      | Works with PHP, Java, Python, Node.js |
| Constraint Support     | Good (PRIMARY KEY, FOREIGN KEY, CHECK, UNIQUE) | Excellent, full SQL standard        | Good (same as MySQL)                  |
| Community Support      | Very large                                     | Large and growing                   | Large                                 |

## Recommendation

**MariaDB is recommended for this project.**

Justification:
1. MariaDB is free and open source, meeting the college's cost
   constraints, with no licensing fees regardless of how large the
   system grows.
2. MariaDB fully supports all constraints required by the system
   (PRIMARY KEY, FOREIGN KEY, CHECK, UNIQUE, NOT NULL), which are
   essential for enforcing the business rules described in the
   assessment (e.g. CAT scores between 0–20, gender restrictions,
   unique student records).
3. MariaDB's syntax is widely documented and beginner-friendly,
   making it appropriate for a system that may be maintained and
   extended by staff with varying levels of technical expertise.
4. MariaDB is fully compatible with PHP and Apache, the most common
   open-source web stack used for building administrative systems
   like this one, should the college later choose to build a web
   interface for the database.

While PostgreSQL offers more advanced features for very large,
complex systems, it was not selected because the Student Services
Management System, while detailed, does not currently require
PostgreSQL's advanced capabilities, such as complex geographic data
types or extremely high write concurrency. MariaDB provides sufficient
performance and feature support for the scale of this system while
remaining simpler to administer.

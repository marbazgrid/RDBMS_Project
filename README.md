# Retail Management System

This project is a sample Retail Management System built with Java, Spring Boot, and MySQL. It demonstrates a typical backend for managing retail operations, including customers, employees, products, orders, loyalty accounts, and analytics.

## Features
- Customer, Employee, Product, Category, and Order management
- Loyalty account tracking
- Analytics endpoints (see `AnalyticsController`)
- Sample data and schema provided in the `schema/` directory
- RESTful API structure

## Project Structure
```
├── schema/
│   ├── V1__create_tables.sql      # SQL for creating all tables
│   ├── V2__indexes.sql            # (Reserved for indexes)
│   └── V3__sample_data.sql        # SQL for inserting sample data
├── src/
│   ├── main/
│   │   ├── java/com/example/retail/
│   │   │   ├── ProjectsApplication.java
│   │   │   ├── controller/        # REST controllers
│   │   │   ├── entity/            # JPA entities
│   │   │   ├── repository/        # Spring Data repositories
│   │   │   └── service/           # Business logic
│   │   └── resources/
│   │       ├── application.yml    # Spring Boot config
│   │       ├── static/
│   │       └── templates/
│   └── test/
│       └── java/com/DB/Projects/  # Test classes
├── pom.xml                        # Maven build file
├── docker-compose.yml             # For running MySQL with Docker
└── README.md                      # Project documentation
```

## Getting Started

### Prerequisites
- Java 17 or later
- Maven
- MySQL (or use Docker)

### Database Setup
1. Start MySQL (or use the provided `docker-compose.yml`).
2. Create a database named `retaildb`.
3. Run the schema and sample data scripts:
   ```
   mysql -u <user> -p retaildb < schema/V1__create_tables.sql
   mysql -u <user> -p retaildb < schema/V3__sample_data.sql
   ```

### Build and Run
1. Build the project:
   ```
   ./mvnw clean install
   ```
2. Run the application:
   ```
   ./mvnw spring-boot:run
   ```

### API Endpoints
- Main endpoints are defined in the `controller` package (e.g., `AnalyticsController`).
- Access API at `http://localhost:8080/` (default).

## Useful Files
- `schema/V1__create_tables.sql`: Table definitions
- `schema/V3__sample_data.sql`: Sample data
- `src/main/resources/application.yml`: App configuration

## License
This project is for educational/demo purposes.

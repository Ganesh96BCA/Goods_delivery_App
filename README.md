

# Goods Delivery & Logistics Management System



![Java](https://img.shields.io/badge/Java-ED8B00?style=flat-square&logo=openjdk&logoColor=white)

![Java Swing](https://img.shields.io/badge/Java-Swing-blue?style=flat-square)

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)

![JDBC](https://img.shields.io/badge/Database-JDBC-orange?style=flat-square)

![Eclipse](https://img.shields.io/badge/Eclipse-IDE-2C2255?style=flat-square&logo=eclipseide&logoColor=white)



## Project Overview



A Java-based desktop application designed to manage goods ordering,

delivery scheduling, and logistics operations through dedicated

customer, driver, and scheduler interfaces.



The project demonstrates object-oriented programming, desktop

application development, relational database integration, and

the Data Access Object (DAO) design pattern.



## Key Features



### Customer Module



\- User registration and login

\- Product browsing and selection

\- Order placement with delivery date and address

\- Order history and order item details

\- Profile management



### Scheduler Module



\- Delivery order selection

\- Driver and route assignment

\- Vehicle capacity information

\- Delivery priority management

\- Word document generation

\- Dashboard refresh



### Driver Module



\- Dedicated driver dashboard

\- Delivery management

\- Marking deliveries as completed



### General Features



\- Role-specific application interfaces

\- MySQL database integration

\- Parameterized SQL queries in DAO operations

\- Environment-based database credentials



## Technology Stack



| Category | Technology |

|---|---|

| Programming Language | Java |

| User Interface | Java Swing |

| Database | MySQL |

| Database Connectivity | JDBC |

| Design Pattern | Data Access Object (DAO) |

| Development Environment | Eclipse IDE |

| Version Control | Git and GitHub |



## System Architecture



```mermaid

flowchart TD

&#x20;   A[Login and Registration] --> B[Customer Dashboard]

&#x20;   A --> C[Scheduler Dashboard]

&#x20;   A --> D[Driver Dashboard]



&#x20;   B --> E[Application Logic]

&#x20;   C --> E

&#x20;   D --> E



&#x20;   E --> F[DAO and Database Operations]

&#x20;   F --> G[JDBC Connection]

&#x20;   G --> H[(MySQL Database)]

```



The application organizes its source code into separate packages

for user interfaces, data access, models, database connectivity,

and application initialization.



## Project Structure



```text

Goods_delivery_App/

├── GoodsDeliveryApp/

│   ├── src/com/delivery/

│   │   ├── dao/

│   │   │   ├── OrderDAO.java

│   │   │   ├── ProductDAO.java

│   │   │   └── UserDAO.java

│   │   ├── main/

│   │   │   ├── MainApp.java

│   │   │   └── TestDataBaseConnection.java

│   │   ├── model/

│   │   │   ├── Product.java

│   │   │   └── User.java

│   │   ├── ui/

│   │   │   ├── CustomerDashboard.java

│   │   │   ├── DriverDashboard.java

│   │   │   ├── EditProfileFrame.java

│   │   │   ├── LoginFrame.java

│   │   │   ├── MyOrdersFrame.java

│   │   │   ├── RegisterFrame.java

│   │   │   └── SchedulerDashboard.java

│   │   └── util/

│   │       └── DBConnection.java

│   ├── icons/

│   └── images/

├── .gitignore

└── README.md

```



## Database Integration



The application uses MySQL for persistent data storage

and JDBC for communication between Java and the database.



Core database tables identified in the application include:



| Table | Purpose |

|---|---|

| users | User information, roles and vehicle details |

| products | Product information |

| orders | Customer orders and delivery information |

| order_items | Products and quantities associated with orders |



## Getting Started

### Prerequisites

- Java JDK 21 or later
- Docker Desktop with Docker Compose
- Git

Maven is executed through Docker, so a separate Maven installation is not required.

### 1. Clone the Repository

```bash
git clone https://github.com/Ganesh96BCA/Goods_delivery_App.git
cd Goods_delivery_App
```

### 2. Configure the Database

Copy the environment configuration template:

```powershell
Copy-Item .env.example .env
notepad .env
```

Configure strong values for DB_PASSWORD and MYSQL_ROOT_PASSWORD.

Start the MySQL database:

```powershell
docker compose up -d
```

The database schema and sample products are initialized automatically on the first startup.

### 3. Build the Application

```powershell
docker run --rm `
-v "${PWD}/GoodsDeliveryApp:/app" `
-v "goods_maven_cache:/root/.m2" `
-w /app `
maven:3.9-eclipse-temurin-21 `
mvn clean package dependency:copy-dependencies
```

### 4. Configure Runtime Credentials

```powershell
$env:DB_URL = "jdbc:mysql://127.0.0.1:3307/GoodsDeliveryApp"
$env:DB_USER = "goods_app"
$securePassword = Read-Host "Enter DB_PASSWORD" -AsSecureString
$env:DB_PASSWORD = (New-Object System.Net.NetworkCredential("", $securePassword)).Password
Remove-Variable securePassword
```

Use the same application database password configured in .env.

### 5. Run the Application

```powershell
cd GoodsDeliveryApp
java -cp "target/classes;target/dependency/*" com.delivery.main.MainApp
```

Register demo accounts for the Customer, Scheduler and Driver roles to explore the complete delivery workflow.

## Application Screenshots

### Login and Registration

| Login | Registration |
|---|---|
| ![Login](docs/screenshots/01-login.png) | ![Registration](docs/screenshots/02-registration.png) |

### Customer Dashboard

![Customer Dashboard](docs/screenshots/03-customer-dashboard.png)

### Order Confirmation

![Order Confirmation](docs/screenshots/04-order-confirmation.png)

### Order History

![Order History](docs/screenshots/09-order-history.png)

### Scheduler Dashboard

![Scheduler Dashboard](docs/screenshots/05-scheduler-dashboard.png)

### Driver Dashboard

![Driver Dashboard](docs/screenshots/06-driver-dashboard.png)

### Completed Delivery

![Completed Delivery](docs/screenshots/07-completed-delivery.png)

### Automated Word Report

![Delivery Report](docs/screenshots/08-delivery-report.png)

## Functional Testing and Validation

The application was rebuilt using Maven and Java 21 and tested on Windows with a Docker-based MySQL 8.4 database.

| Test Scenario | Result |
|---|---|
| Maven compilation and packaging | Passed |
| Customer authentication | Passed |
| Product retrieval and image loading | Passed |
| Customer order creation | Passed |
| Scheduler authentication | Passed |
| Order retrieval and driver assignment | Passed |
| Truck capacity calculation | Passed |
| Word report generation | Passed |
| Driver authentication | Passed |
| Assigned mission retrieval | Passed |
| Delivery completion | Passed |
| MySQL data persistence | Passed |

### End-to-End Validation Results

| Metric | Verified Result |
|---|---|
| Products ordered | 4 |
| Total delivery weight | 50 kg |
| Truck capacity | 1000 kg |
| Capacity utilization | 5% |
| Delivery priority | 1 |
| Final order status | COMPLETED |

These results represent a manually tested demonstration workflow using synthetic data, not comprehensive automated testing.

## Development Environment Modernization

- Introduced Maven dependency management.
- Reconstructed the MySQL schema from existing Java source code.
- Added Docker Compose for reproducible database setup.
- Replaced hardcoded database credentials with environment variables.
- Added database initialization scripts and sample products.
- Validated the complete customer-to-driver delivery workflow.


## Technical Competencies Demonstrated



\- Object-Oriented Programming

\- Java desktop application development

\- Event-driven GUI programming

\- Relational database integration

\- SQL and parameterized queries

\- Data Access Object design pattern

\- Multi-role application design

\- Delivery workflow management

\- Environment-based configuration

\- Git version control



## Current Limitations and Future Improvements



This project is a desktop application prototype.



Potential improvements include:



\- Version-controlled database schema and sample data

\- Password hashing and improved authentication

\- Dedicated least-privilege database account

\- Stronger input validation and authorization

\- Automated unit and integration testing

\- Maven or Gradle dependency management

\- Automated delivery route optimization

\- REST API and web-based interface



## Author



**Ganesh Jaisankar**



MSc Software Engineering & Digital Transformation



[GitHub](https://github.com/Ganesh96BCA) |

[LinkedIn](https://www.linkedin.com/in/ganesh-jaisankar/)

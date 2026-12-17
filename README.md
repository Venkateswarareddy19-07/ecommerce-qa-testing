\# E-Commerce End-to-End QA Testing Project



\## Project Overview



This project demonstrates end-to-end software testing activities for an e-commerce application. It covers manual functional testing, REST API testing, and SQL database testing.



The objective is to validate application functionality, API responses, data integrity, business rules, and database constraints while documenting test cases and execution evidence.



\## Testing Scope



The project covers three independent testing environments:



| Testing Area | Application / Platform |

|---|---|

| Manual UI Testing | SauceDemo |

| API Testing | DummyJSON |

| Database Testing | Local PostgreSQL Sample Database |



\*\*Important:\*\* SauceDemo, DummyJSON, and the local PostgreSQL database are separate testing environments. The API and database tests do not represent the actual backend of SauceDemo.



\## Tools and Technologies



\- Manual Testing

\- Postman

\- REST API Testing

\- PostgreSQL

\- SQL

\- Google Sheets / Excel

\- JSON

\- Git and GitHub



\## 1. Manual Testing – SauceDemo



Application: https://www.saucedemo.com/



Performed functional testing of the e-commerce application, covering:



\- Login and authentication

\- Product listing and details

\- Product sorting

\- Shopping cart operations

\- Checkout process

\- Order confirmation

\- Error message validation



\*\*Execution Summary\*\*



| Module | Test Cases | Status |

|---|---:|---|

| Login | 8 | Passed |

| Products | 8 | Passed |

| Cart | 7 | Passed |

| Checkout | 8 | Passed |

| \*\*Total\*\* | \*\*31\*\* | \*\*Passed\*\* |



\## 2. API Testing – DummyJSON



API Platform: https://dummyjson.com/



Performed REST API testing using Postman.



\*\*API Operations Tested\*\*



| Test ID | HTTP Method | Scenario |

|---|---|---|

| API\_001 | GET | Retrieve all products |

| API\_002 | GET | Retrieve a single product |

| API\_003 | GET | Verify invalid product ID |

| API\_004 | POST | Create a product |

| API\_005 | PUT | Update product details |

| API\_006 | PATCH | Update product price |

| API\_007 | DELETE | Verify product deletion |



\*\*Validation Activities\*\*



\- HTTP status code verification

\- Response body validation

\- Product ID and field validation

\- Updated field verification

\- Error response validation

\- Postman automated assertions



\*\*Note:\*\* DummyJSON simulates POST, PUT, PATCH, and DELETE operations. Successful responses do not mean the server's underlying data has been permanently changed.



\## 3. Database Testing – PostgreSQL



Database: `ecommerce\_test\_db`



Created a separate sample e-commerce database containing four relational tables:



\- customers

\- products

\- orders

\- order\_items



\*\*Database Testing Activities\*\*



\- Data retrieval and verification

\- INNER JOIN and LEFT JOIN validation

\- Aggregate functions (COUNT, SUM)

\- GROUP BY and ORDER BY

\- Duplicate email validation

\- NULL value validation

\- Primary key and foreign key validation

\- CHECK constraint validation

\- Order total calculation

\- Completed order revenue calculation

\- Product-wise sales quantity calculation



\*\*Database Test Execution Summary\*\*



| Metric | Result |

|---|---:|

| Total SQL Test Cases | 25 |

| Passed | 25 |

| Failed | 0 |

| Pass Percentage | 100% |



\*\*Key Results\*\*



\- Customers: 5

\- Products: 6

\- Orders: 5

\- Order Items: 9

\- Completed Order Revenue: ₹66,500.00

\- Order Total Validation: All 5 orders passed


## 4. Project Test Results

| Testing Type | Test Coverage | Passed | Failed | Result |
|---|---:|---:|---:|---|
| Manual Testing | 31 test cases | 31 | 0 | 100% Passed |
| API Testing | 7 API requests | 7 | 0 | Successfully Completed |
| Database Testing | 25 test cases | 25 | 0 | 100% Passed |

**Overall:** 56 manual and database test cases passed, along with 7 successfully tested API requests.


The API collection includes seven requests with automated assertions. The individual assertion counts are documented in the API test results.



ecommerce-qa-testing/
│
├── 01_Test_Plan/
│   └── Test_Plan.md
│
├── 02_Test_Scenarios/
│   └── Test_Scenarios.md
│
├── 03_Test_Cases/
│   └── Manual_Test_Cases.xlsx
│
├── 04_API_Testing/
│   ├── API_Test_Cases.md
│   └── Ecommerce_API_Testing.postman_collection.json
│
├── 05_Database_Testing/
│   ├── SQL_Test_Cases.md
│   ├── SQL_Test_Queries.sql
│   └── Database_Test_Execution_Report.md
│
├── 06_Bug_Reports/
│
├── 07_Test_Execution_Reports/
│   └── Manual_Test_Execution_Report.md
│
├── 08_Screenshots_Evidence/
│
├── 09_Test_Data/
│
└── README.md


\## 6. Screenshots and Evidence



The `08\_Screenshots\_Evidence` folder contains screenshots demonstrating API responses and SQL query execution results.



Evidence includes:



\- GET, POST, PUT, PATCH, and DELETE API responses

\- SQL JOIN validation

\- Order total calculation validation

\- Order status distribution

\- Completed order revenue

\- Product-wise sales quantity



\## 7. Learning Outcomes



Through this project, I practiced:



\- Writing and executing functional test cases

\- Testing e-commerce workflows

\- Validating REST APIs using Postman

\- Writing SQL queries for database testing

\- Verifying data integrity and relationships

\- Testing database constraints

\- Documenting test results and evidence

\- Organizing QA project artifacts for version control



\## 8. Project Status



\*\*Completed:\*\* Manual functional testing, API testing exercises, and PostgreSQL database testing documentation.



This is a learning and portfolio project developed to demonstrate practical software testing skills.


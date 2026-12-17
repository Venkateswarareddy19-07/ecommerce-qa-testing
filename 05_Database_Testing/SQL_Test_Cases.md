\# E-Commerce Database Testing – SQL Test Cases



\## 1. Project Information



\- \*\*Project:\*\* E-Commerce End-to-End QA Testing

\- \*\*Testing Type:\*\* Database Testing

\- \*\*Database:\*\* PostgreSQL

\- \*\*Database Name:\*\* ecommerce\_test\_db

\- \*\*Environment:\*\* Local sample database

\- \*\*Tables Tested:\*\* customers, products, orders, order\_items

\- \*\*Total SQL Test Cases:\*\* 25

\- \*\*Overall Status:\*\* 25 Passed



\## 2. Test Case Summary



| Test ID | Test Scenario | Expected Result | Actual Result | Status |

|---|---|---|---|---|

| SQL\_001 | Verify customer records | 5 customer records returned | 5 records returned | Passed |

| SQL\_002 | Verify product records | 6 product records returned | 6 records returned | Passed |

| SQL\_003 | Verify order records | 5 order records returned | 5 records returned | Passed |

| SQL\_004 | Verify order item records | 9 order item records returned | 9 records returned | Passed |

| SQL\_005 | Validate JOIN across related tables | Correct matching records returned | 9 matching records returned | Passed |

| SQL\_006 | Validate order total calculations | Stored totals match calculated totals | All 5 orders matched | Passed |

| SQL\_007 | Check negative product prices and stock | No invalid records | 0 invalid records | Passed |

| SQL\_008 | Check duplicate customer emails | No duplicate emails | 0 duplicates | Passed |

| SQL\_009 | Validate order item foreign keys | All references valid | 0 invalid references | Passed |

| SQL\_010 | Check mandatory fields for NULL values | No NULL values in required fields | 0 NULL values | Passed |

| SQL\_011 | Validate order statuses | Only allowed statuses present | 0 invalid statuses | Passed |

| SQL\_012 | Validate customer references in orders | All orders reference existing customers | 0 invalid references | Passed |

| SQL\_013 | Attempt duplicate customer email | Database rejects duplicate email | Duplicate key violation returned | Passed |

| SQL\_014 | Attempt negative product price | Database rejects negative price | CHECK constraint violation returned | Passed |

| SQL\_015 | Attempt negative product stock | Database rejects negative stock | CHECK constraint violation returned | Passed |

| SQL\_016 | Attempt order with invalid customer ID | Database rejects invalid reference | Foreign key violation returned | Passed |

| SQL\_017 | Attempt order item with invalid product ID | Database rejects invalid reference | Foreign key violation returned | Passed |

| SQL\_018 | Attempt zero order item quantity | Database rejects zero quantity | CHECK constraint violation returned | Passed |

| SQL\_019 | Attempt negative order item unit price | Database rejects negative price | CHECK constraint violation returned | Passed |

| SQL\_020 | Attempt negative order total | Database rejects negative total | CHECK constraint violation returned | Passed |

| SQL\_021 | Verify order status distribution | Correct count for each status | 4 statuses returned with expected counts | Passed |

| SQL\_022 | Calculate completed order revenue | Total should be 66,500.00 | 66,500.00 returned | Passed |

| SQL\_023 | Find customers without orders | No customers without orders | 0 rows returned | Passed |

| SQL\_024 | Find products never ordered | No products without order items | 0 rows returned | Passed |

| SQL\_025 | Calculate total quantity sold per product | Correct product-wise quantities | All 6 products returned | Passed |



\## 3. Database Validation Coverage



The following database testing concepts were covered:



\- SELECT queries and data verification

\- INSERT operations

\- INNER JOIN and LEFT JOIN

\- GROUP BY and ORDER BY

\- Aggregate functions such as COUNT and SUM

\- Data integrity validation

\- NULL value validation

\- Duplicate data validation

\- Primary key and foreign key constraints

\- CHECK constraints

\- Order total and revenue calculations

\- Product-wise sales aggregation

\- Negative data validation



\## 4. Key SQL Validation Results



\- Total customers: 5

\- Total products: 6

\- Total orders: 5

\- Total order items: 9

\- Completed orders: 2

\- Completed order revenue: ₹66,500.00

\- Customers without orders: 0

\- Products never ordered: 0



\## 5. Test Execution Summary



| Metric | Result |

|---|---:|

| Total Test Cases | 25 |

| Passed | 25 |

| Failed | 0 |

| Pass Percentage | 100% |



\*\*Final Result:\*\* All 25 SQL database test cases passed successfully. PostgreSQL data integrity rules and constraints behaved as expected during validation.



\## 6. Important Project Note



This PostgreSQL database is a separately created local sample database used for practicing and demonstrating SQL database testing. It is not the backend database of SauceDemo or DummyJSON.


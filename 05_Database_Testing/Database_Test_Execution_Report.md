\# E-Commerce Database Testing – Execution Report



\## 1. Project Information



| Field | Details |

|---|---|

| Project Name | E-Commerce End-to-End QA Testing |

| Testing Type | Database Testing |

| Database | PostgreSQL |

| Database Name | ecommerce\_test\_db |

| Environment | Local |

| Execution Period | 16–17 December 2026 |

| Tester | QA Project |



\## 2. Execution Summary



| Metric | Result |

|---|---:|

| Total Test Cases | 25 |

| Passed | 25 |

| Failed | 0 |

| Blocked | 0 |

| Pass Percentage | 100% |



\*\*Overall Execution Status: PASSED\*\*



\## 3. Testing Scope



The following database tables were tested:



\- customers

\- products

\- orders

\- order\_items



Testing covered data validation, relationships between tables, calculations, and database constraints.



\## 4. Testing Activities Performed



1\. Verified customer, product, order, and order item records.

2\. Validated relationships using INNER JOIN and LEFT JOIN.

3\. Compared stored order totals with calculated order item totals.

4\. Checked for duplicate customer email addresses.

5\. Validated mandatory fields and NULL values.

6\. Checked product prices and stock values.

7\. Validated order statuses and customer references.

8\. Tested primary key, foreign key, UNIQUE, and CHECK constraints.

9\. Calculated revenue from completed orders.

10\. Verified customers without orders and products never ordered.

11\. Calculated product-wise sales quantities.



\## 5. Key Validation Results



| Validation | Actual Result |

|---|---|

| Customer records | 5 |

| Product records | 6 |

| Order records | 5 |

| Order item records | 9 |

| Completed orders | 2 |

| Completed order revenue | ₹66,500.00 |

| Customers without orders | 0 |

| Products never ordered | 0 |

| Order total calculations | All 5 matched |

| Product-wise sales | All 6 products returned |



\## 6. Constraint Testing



The database correctly rejected the following invalid operations:



\- Duplicate customer email insertion.

\- Negative product price.

\- Negative product stock.

\- Order with a nonexistent customer ID.

\- Order item with a nonexistent product ID.

\- Zero order item quantity.

\- Negative order item unit price.

\- Negative order total.



All eight negative test cases produced the expected database constraint errors.



\## 7. Evidence Captured



The following screenshots were saved in `08\_Screenshots\_Evidence`:



1\. SQL\_005\_Join\_Validation.png

2\. SQL\_006\_Order\_Total\_Validation.png

3\. SQL\_022\_Completed\_Order\_Revenue.png

4\. SQL\_021\_Order\_Status\_Distribution.png

5\. SQL\_025\_Product\_Wise\_Sales.png



\## 8. Conclusion



All 25 database test cases were executed successfully, with 25 passed and 0 failed.



The testing confirmed that the PostgreSQL sample database maintained expected data integrity, enforced database constraints, and returned correct results for SQL queries and calculations.



\*\*Final Result: Database testing completed successfully.\*\*



\## 9. Project Note



This is a separately created local PostgreSQL sample database for SQL and database testing practice. It is not the backend database of SauceDemo or DummyJSON.


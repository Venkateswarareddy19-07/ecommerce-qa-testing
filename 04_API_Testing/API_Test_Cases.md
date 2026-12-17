# API Test Cases

**Project:** E-Commerce End-to-End QA Testing  
**API Practice Platform:** DummyJSON  
**Base URL:** https://dummyjson.com

| Test Case ID | Description | Method | Endpoint | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|---|
| API_001 | Verify retrieval of all products | GET | `/products` | 200 OK with product data in JSON format | Received 200 OK with product data | Pass |
| API_002 | Verify retrieval of a single product | GET | `/products/1` | 200 OK with the requested product details | Received 200 OK with ID 1 and product details | Pass |
| API_003 | Verify response for invalid product ID | GET | `/products/99999` | 404 Not Found with an appropriate error message | Received 404 with message: Product with id '99999' not found | Pass |
| API_004 | Verify product creation using POST | POST | `/products/add` | 201 Created with product details | Received ID 195 and the submitted product details | Pass |
| API_005 | Verify updating a product using PUT | PUT | `/products/1` | Successful response with updated product details | Received 201 with updated title, price, description and category | Pass |
| API_006 | Verify partial product update using PATCH | PATCH | `/products/1` | 200 OK with only the requested field updated | Received 200; price updated to 95000 and other fields remained unchanged | Pass |
| API_007 | Verify product deletion using DELETE | DELETE | `/products/1` | 200 OK with deletion confirmation | Received 200 with isDeleted: true and deletedOn timestamp | Pass |

  
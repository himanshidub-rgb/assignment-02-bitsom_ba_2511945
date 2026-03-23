// OP1: insertMany() — insert all 3 documents from sample_documents.json
db.products.insertMany([
  { "name": "Laptop", "category": "Electronics", "price": 45000, "stock": 10 },
  { "name": "Smartphone", "category": "Electronics", "price": 15000, "stock": 25 },
  { "name": "Milk", "category": "Groceries", "price": 60, "expiry_date": ISODate("2024-12-01T00:00:00Z") }
]);

// OP2: find() — retrieve all Electronics products with price > 20000
db.products.find({
  category: "Electronics",
  price: { $gt: 20000 }
});

// OP3: find() — retrieve all Groceries expiring before 2025-01-01
db.products.find({
  category: "Groceries",
  expiry_date: { $lt: ISODate("2025-01-01") }
});

// OP4: updateOne() — add a "discount_percent" field to a specific product
db.products.updateOne(
  { name: "Laptop" },
  { $set: { "discount_percent": 10 } }
);

// OP5: createIndex() — create an index on category field and explain why
db.products.createIndex({ category: 1 });
/* Reasoning: Creating an index on the 'category' field significantly improves query performance 
by allowing MongoDB to traverse a B-tree structure rather than performing a 'Collection Scan' 
(checking every single document). This is especially beneficial since 'category' is used 
as a primary filter in OP2 and OP3.
*/
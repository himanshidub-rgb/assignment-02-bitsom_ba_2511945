## Normalization Justification

Update Anomaly

An Update Anomaly is when data is changing but does not change in another place.

Example:

order_id	sales_rep_id	sales_rep_name	sales_rep_email	office_address
ORD1114	SR01	Deepak Joshi	deepak@corp.com	Mumbai HQ, Nariman Point, Mumbai - 400021
ORD1044	SR01	Deepak Joshi	deepak@corp.com	Mumbai HQ, Nariman Point, Mumbai - 400021
ORD1170	SR01	Deepak Joshi	deepak@corp.com	Mumbai HQ, Nariman Pt, Mumbai -400021


Insert Anomaly

An Insert Anomaly is when a new data cannot be added to the database without also adding unrelated data.

Example: A new Product (e.g., P0010, "Keyboard") cannot be added to the system's catalog until a customer actually places an order for it.


Delete Anomaly

A Delete Anomaly is when you want to delete a record but you unintentionally cause the loss of other information.

Example: Product P008 (Webcam) has only one record and deleting it would result in loss of product's complete information.

order_id	product_id	   product_name	     category
ORD1185	     P008	         Webcam	         Electronics
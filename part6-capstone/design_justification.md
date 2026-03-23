## Storage Systems

To handle the four goals, I used different storage systems based on what each task needs.

For readmission prediction, I chose a data lake because it can store large amounts of raw historical data like patient records, treatments, and lab results. This is useful for training AI models since they need flexible and detailed data.

For doctor queries, I used a relational database (OLTP) to store structured patient data. On top of that, a search or vector layer helps interpret natural language queries and quickly find relevant patient history.

For monthly reports, I used a data warehouse. It stores cleaned and organized data, making it easy to run analytical queries like bed occupancy and department costs.

For real-time ICU vitals, I used a time-series database or streaming system. These are designed to handle continuous data flow and support real-time monitoring and alerts.

## OLTP vs OLAP Boundary

The OLTP side includes systems like EHR and ICU devices that handle daily operations (inserts, updates, real-time data). These systems need to be fast and reliable.

The OLAP side begins after the data passes through an ETL/ELT pipeline. This layer extracts and transforms data from OLTP systems and loads it into the data lake or warehouse.

Once the data is in these analytical systems, it is used for reporting, dashboards, and AI models like readmission prediction.

This separation is important because it prevents heavy analytics queries from slowing down the operational systems used by doctors and staff.

## Trade-offs

One major trade-off in this design is between real-time data and accuracy.

Real-time systems (like ICU monitoring) focus on speed, so the data may not always be perfectly clean or consistent. On the other hand, reports and analytics need accurate and well-processed data.

To handle this, I would use a hybrid approach:

A real-time layer for live monitoring and alerts
A batch layer for cleaned and accurate reporting

This means doctors can see live data when needed, while management gets reliable reports later.

Also, labeling data clearly (e.g., “live” vs “final”) helps avoid confusion.

This way, the system balances speed and accuracy, which is especially important in healthcare.
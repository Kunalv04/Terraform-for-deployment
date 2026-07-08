## Query Optimization

To improve the performance of the aggregation query, the following composite index was created:

```sql
CREATE INDEX idx_city_created_org_status
ON hotel_bookings (city, created_at, org_id, status);

```
Why this index?
city is placed first because it is filtered using an equality condition.
created_at is second because it is filtered using a range condition.
org_id and status are included since they are used in the GROUP BY clause.

This index allows MySQL to quickly locate rows matching the city and created_at filters before performing the aggregation, reducing the number of rows scanned and improving query execution time.
SELECT * FROM trips;
SELECT * FROM riders;
SELECT * FROM cars;

-- join riders and cars
SELECT riders.first,
   riders.last,
   cars.model
FROM riders, cars;

-- create a trip log
select *
from trips
left join riders
  on trips.rider_id = riders.id;

-- combine trips and cars using inner join
select *
from trips
join cars
  on trips.car_id = cars.id;

--stacking riders and riders2 tables
select *
from riders
union
select *
from riders2;

-- average cost for a trip
select round(avg(cost), 2)
from trips;

--email campaign for irregular users
select *
from riders
where total_trips < 500
union
select *
from riders2
where total_trips < 500;

--Counting active cars
select count(*)
from cars
where status = 'active';

-- highest trips completed
select *
from cars
order by trips_completed desc
limit 2;


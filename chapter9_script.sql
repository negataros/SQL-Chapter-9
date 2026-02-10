select * from ecd;

select * from population;

select * from unemployment;





-- Question 1: Use a window function to add columns showing:
		-- The maximum population (max_pop) for each county.
		-- The minimum population (min_pop) for each county.
select
	county,
	year,
	max(population) over() as max_pop,
	min(population) over() as min_pop
from population
order by year;




-- Question 2: Rank counties from largest to smallest population for each year.
SELECT
	county,
	year,
	rank() over(partition by county order by population) as pop_rank
from population;




-- Question 3: Use the unemployment table:
	-- Calculate the rolling 12-month average unemployment rate using the unemployment table.
	-- Include the current month and the preceding 11 months.
	-- Hint: Reference two columns in the ORDER BY argument (county and period).
select
	distinct period_name,
	county,
	round(avg(value) over(
		partition by county
		order by county, period
		rows between 12 preceding and current row
		), 2) as avg_unemployment
from unemployment;

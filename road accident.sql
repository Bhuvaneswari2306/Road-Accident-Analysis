select * from road_accident

---current year casualities
select sum(number_of_casualties) as CY_Casualties
from road_accident
where year(accident_date)='2022'

---CY accidents
select count(distinct accident_index) as CY_Accidents
from road_accident
where year(accident_date)='2022'

---CY Fatal Accidents
select sum(number_of_casualties) as CY_Fatal_Accidents
from road_accident
where year(accident_date)='2022' and accident_severity= 'Fatal'

---CY Serious Accidents
select sum(number_of_casualties) as CY_Serious_Accidents
from road_accident
where year(accident_date)='2022' and accident_severity= 'Serious'

---CY Slight Accidents
select sum(number_of_casualties) as CY_Serious_Accidents
from road_accident
where year(accident_date)='2022' and accident_severity= 'Slight'

---% total of CY Casualties
SELECT CAST(SUM(number_of_casualties) AS DECIMAL(10,2)) AS CY_Casualties 
FROM road_accident 
WHERE YEAR(accident_date) = '2022';

--Casualities by vehicle type
SELECT
    CASE
        WHEN vehicle_type IN ('Agricultural vehicle') 
            THEN 'Agricultural'

        WHEN vehicle_type IN ('Car', 'Taxi/Private hire car') 
            THEN 'Cars'

        WHEN vehicle_type IN (
            'Motorcycle over 500cc and under',
            'Motorcycle 125cc and under',
            'Motorcycle over 125cc and up to 500cc',
            'Motorcycle over 500cc',
            'Pedal cycle'
        ) 
            THEN 'Bike'

        WHEN vehicle_type IN (
            'Bus or coach (17 or more pass seats)',
            'Minibus (8 - 16 passenger seats)'
        ) 
            THEN 'Bus'

        WHEN vehicle_type IN (
            'Goods over 3.5t. and under 7.5t',
            'Van / Goods 3.5 tonnes mgw or under'
        ) 
            THEN 'Van'

        ELSE 'Other'
    END AS vehicle_group,
sum(number_of_casualties) as CY_Casualties
from road_accident where year(accident_date)= '2022'
group by 
    CASE
        WHEN vehicle_type IN ('Agricultural vehicle') 
            THEN 'Agricultural'

        WHEN vehicle_type IN ('Car', 'Taxi/Private hire car') 
            THEN 'Cars'

        WHEN vehicle_type IN (
            'Motorcycle over 500cc and under',
            'Motorcycle 125cc and under',
            'Motorcycle over 125cc and up to 500cc',
            'Motorcycle over 500cc',
            'Pedal cycle'
        ) 
            THEN 'Bike'

        WHEN vehicle_type IN (
            'Bus or coach (17 or more pass seats)',
            'Minibus (8 - 16 passenger seats)'
        ) 
            THEN 'Bus'

        WHEN vehicle_type IN (
            'Goods over 3.5t. and under 7.5t',
            'Van / Goods 3.5 tonnes mgw or under'
        ) 
            THEN 'Van'

        ELSE 'Other'
    END

--CY Casualties vs PY casualties monthly trend
select datename(month,accident_date) as month_name,sum(number_of_casualties)as CY_casualties from road_accident where year(accident_date) ='2022'
group by datename(month,accident_date)

--Casualties by road type
select road_type , sum(number_of_casualties) as CY_casualties from road_accident where year(accident_date) ='2022'
group by road_type

--Casualties by urban/Rural
select urban_or_rural_area, cast(sum(number_of_casualties) as decimal(10,2))*100/
(select cast(sum(number_of_casualties) as decimal(10,2)) from road_accident where year(accident_date) ='2022')
as CY_casualties from road_accident where year(accident_date) ='2022'
group by urban_or_rural_area

--CAsualties by light conditions
SELECT 
    CASE 
        WHEN light_conditions IN ('Daylight') THEN 'Day' 
        WHEN light_conditions IN ('Darkness - lighting unknown', 'Darkness - lights lit', 'Darkness - lights unlit', 'Darkness - no lighting') THEN 'Night' 
    END AS light_conditions, 
    CAST(SUM(number_of_casualties) AS DECIMAL(10,2)) * 100 / 
    (SELECT CAST(SUM(number_of_casualties) AS DECIMAL(10,2)) FROM road_accident WHERE YEAR(accident_date) = 2022) AS casualty_pct
FROM road_accident 
WHERE YEAR(accident_date) = 2022 
GROUP BY 
    CASE 
        WHEN light_conditions IN ('Daylight') THEN 'Day' 
        WHEN light_conditions IN ('Darkness - lighting unknown', 'Darkness - lights lit', 'Darkness - lights unlit', 'Darkness - no lighting') THEN 'Night' 
    END;

--top 10 locations by number of casualties
select top 10 local_authority, SUM(number_of_casualties) as Total_casualties from road_accident
group by local_authority
order by Total_casualties desc





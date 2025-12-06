

=--RETRIVEL OF AN DATA BY USING WHERE CONDITIONS---


--table_name ---
 SELECT*FROM PUBLIC.PERFORMANCE;

-- 01 RETRIVE ONLY AA FROM MKT_CARRIER

SELECT * FROM PUBLIC.PERFORMANCE WHERE mkt_carrier ='AA';

-- 02 FIND THE FLIGHT DELAYED MORE THEN 30 MINUTES

SELECT  mkt_carrier,fl_date,origin,dest,arr_delay_new FROM
PUBLIC.PERFORMANCE WHERE arr_delay_new >30;

--03 FIND FLIGHT DLEAY EITHER DEP OR ARR DELAY OF MORE THEN 30
SELECT mkt_carrier,origin,dest
,arr_delay_new,dep_delay_new FROM PUBLIC.
PERFORMANCE WHERE arr_delay_new >30 OR Dep_delay_new>30 ORDER BY DEP_DELAY_NEW; 

--04 find retrive flight operators by using in --
SELECT * FROM PERFORMANCE where mkt_carrier in ('AA', 'DL', 'UA');

--05 USING NUL KEY WORD --
SELECT * FROM public.performance WHERE arr_delay_new IS NULL;

--06 USE LIKE FOR MATCHING PATTER --
SELECT * FROM public.performance WHERE dest LIKE 'S%';

---07 Show all flights that: belong to 'DL' or 'UA' 
  --departed from airports starting with 'L'
  --and have arrival delay less than 15 minutes---
SELECT * FROM public.performance WHERE mkt_carrier IN ('DL','UA')
AND origin LIKE ('L%') AND arr_delay_new <15 ;

--08 BEST PERFORMING CAREE --Show all carriers with average arrival delay less than 10 minutes.-
SELECT MKT_CARRIER ,ROUND(AVG(arr_delay_new),2) AS AVG_DELAY
FROM public.performance WHERE arr_delay_new IS NOT NULL
GROUP BY MKT_CARRIER HAVING ROUND(AVG(arr_delay_new),2)<13 


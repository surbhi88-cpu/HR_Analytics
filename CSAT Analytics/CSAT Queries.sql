create database CSAT_analytics;
select * from CSAT;
select count(*) from CSAT;

-- Monthly trends
select call_timestamp,
year(call_timestamp) as Years,
month(call_timestamp) as Months,
dayname(call_timestamp) as Days,
weekday(call_timestamp) as weekdays
from CSAT;

-- divide into categories
select csat_score,
case
when csat_score>= 4 then 'satisfied'
when csat_score between 2 and 3 then 'neutral'
else 'dissatisfied'
end as 'csat categories'
from CSAT;

-- calculate sentiment score 
select sentiment,
case
when sentiment ='Very Negative' then -2
when sentiment ='Negative' then -1
when sentiment ='Neutral' then 0
when sentiment ='positive' then 1
when sentiment ='Very positive' then 2
else null
end as sentiment_score
from CSAT;

-- Calculate Average Sentiment by Call Center
select call_center,
avg(case
when sentiment ='Very Negative' then -2
when sentiment ='Negative' then -1
when sentiment ='Neutral' then 0
when sentiment ='positive' then 1
when sentiment ='Very positive' then 2
else null
end) as avg_sentiment_score
from csat
group by call_center 
order by avg_sentiment_score desc;

-- correlation analysis
select response_time,
case
when response_time = 'within SLA' then 1
else 0
end as 'SLA Status'
from csat;

-- call duration
select call_duration_in_minutes,
case 
when call_duration_in_minutes <=10 then 'short'
when call_duration_in_minutes between 10 and 30 then 'medium'
else 'long'
end as call_length
from csat;

-- Avg CSAT Score
select avg(csat_score) as Avg_cst_score
from CSAT;

-- CSAT by channel
select channel, avg(csat_score) as Avg_cst_score
from csat
group by channel
order by Avg_cst_score desc;

-- CSAT vs Response Time
select response_time, avg(csat_score) as Avg_cst_score
from csat
group by response_time;

-- Top Reasons for Calls
select reason, count(*) as total_calls
from csat
group by reason order by total_calls desc;

-- Call Volume by Day
select dayname(call_timestamp) as day, count(*) as total_calls
from csat
group by day;

-- worst performing Cities
select city, avg(csat_score) as Avg_cst_score
from csat
group by city order by Avg_cst_score desc limit 10;

-- SLA performance
select round(sum(case
when response_time='within SLA' then 1
else 0
end)*100.0/count(*),2) as 'SLA Percentage'
from csat;

-- call center performance
select call_center, avg(csat_score) as Avg_cst_score 
from csat
group by call_center order by Avg_cst_score desc;

-- correlation
select call_duration_in_minutes, avg(csat_score) as Avg_cst_score 
from csat
group by call_duration_in_minutes order by call_duration_in_minutes;

-- What are the top 3 reasons for "Negative" sentiment?
select reason, count(*)as score from csat
where sentiment_score <0
group by reason
order by score limit 3;

select * from CSAT;




USE sample_data

Select * from dbo.Dataset;


--Retrieve customers with a billing question
Select customer_name, city, 'state', reason
From dbo.Dataset
Where reason = 'Billing Question';


--Retrieve the top 2 customers wth the longest call duration
Select top 2 
customer_name, call_duration_in_minutes, call_center
From Dataset
Order By call_duration_in_minutes DESC;

--Retrieve the channel that had the longest average call duration in minutes for calls between 10/1/2020 and 10/31/2020. 
--Display the channel and the average call duration, ordered by the average duration in descending order

Select channel, Round(AVG(call_duration_in_minutes), 1) as average_length
From Dataset
Where call_timestamp >= '2020-10-1' and call_timestamp <= '2020-10-31'
Group By channel
Order By average_length DESC;

--Find the reasons for calls where the average call duration is greater than 20 minutes.
--Display the reason and the average call duratio, ordered by the average cal duration in descending order

Select reason, Round(AVG(call_duration_in_minutes),1) as average_calls
From Dataset
Group By reason
Having AVG(call_duration_in_minutes) > 20
Order By average_calls DESC;
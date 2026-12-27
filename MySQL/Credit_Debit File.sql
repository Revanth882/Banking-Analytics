USE credit_debit_analytics;

-- KPI 1.Total Credit Amount
select 
      concat(round(sum(amount)/1000000,2),"M") as Total_Credit_Amount 
from debit_credit_transactions
where `Transaction Type`='credit';

-- KPI 2.Total Debit Amount 
select 
      concat(round(sum(amount)/1000000,2),"M") as Total_Debit_Amount
from debit_credit_transactions
where `Transaction Type`="debit";

-- KPI 3.Credit to Debit Ratio
select 
       concat(round(sum(case when `Transaction Type`='credit' 
       then amount else 0 end )/
		            sum(case when `Transaction Type`="debit" 
                    then amount else 0 end)*100,0),"%") as Credit_to_debit_ratio
from debit_credit_transactions;

-- KPI 4.Net Transaction Amount
select 
        concat(round((sum(case when `transaction type`='credit' 
        then amount else 0 end )-
        sum(case when `transaction type`='debit' then amount else 0 end))/1000,2),'K') as Net_Transaction_Amount
from debit_credit_transactions;

-- KPI 5.Account Activity Ratio
select 
       round(count(distinct `account number`)/count(`account number`),2)
       as Acount_Activity_Ratio
from debit_credit_transactions;

-- KPI 6.Transactions per Month
with cte as ( select 
                     monthname(`transaction date`)as Month_Name,
                     month(`transaction date`) as Month_Number, 
                     count(*) as Total_Transactions
             from debit_credit_transactions 
             group by  monthname(`transaction date`),month(`transaction date`) 
             )
select  
       Month_Name,
       Total_Transactions 
from cte 
order by Month_Number asc;

-- KPI 7.Total Transaction Amount by Branch
select 
       branch as Branch,
       sum(amount) as Total_Amount
from debit_credit_transactions
group by branch
order by Total_Amount desc;

-- KPI 8.Transaction Volume by Bank
select 
       `bank name` as Bank,
       sum(amount) as Total_Amount
from debit_credit_transactions
group by `bank name`
order by Total_Amount desc;

-- KPI 9.Transaction Method Distribution
select 
       `transaction method` as Transaction_Method,
       count(*) as Total_Count,
       concat(round(count(*)*100.0/(select count(*)
       from debit_credit_transactions),2),"%") as Total_Percentage
from debit_credit_transactions
group by `transaction method`
order by Total_Count desc;

-- KPI 10.Branch Transaction Growth
with cte as  (select 
					  branch,
                      monthname(`transaction date`) as Month_Name,
                      month(`transaction date`) as Month_number,
                      sum(amount) as Total_Amount,
                      lag(sum(amount)) over(partition by branch order by month(`transaction date`) asc) as Previous_Amount
			  from debit_credit_transactions
              group by branch,monthname(`transaction date`), month(`transaction date`))
select 
	   branch,
       Month_Name,
       concat(round((Total_Amount - Previous_Amount)/Previous_Amount*100,2),'%') as MOM_Growth
from cte;

-- KPI 11.High-Risk Transaction Flag
with Risk_Flag as ( select
                           Amount,
						   percent_rank() over (order by Amount) as Amount_Percentile
                    from debit_credit_transactions)
select
    concat(round(count(*)/1000,0),"K") as High_Risk_Transaction_Count
from Risk_Flag
where Amount_Percentile >= 0.95;

-- KPI 12.Suspicious Transaction Frequency
with Risk_Flag as (
    select
        Amount,
        percent_rank() over(
            order by Amount
        ) as Amount_Percentile
    from debit_credit_transactions
)
select
    concat(round(count(case when Amount_Percentile >= 0.95 then 1 end) * 100.0 / count(*),2),'%') as Suspicious_Transaction_Frequency
from Risk_Flag;



       
       





















































 
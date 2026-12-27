use banking_analytics;
-- KPI 1.Total Clients
select 
       count(*) as Total_Clients
from dim_client;

-- KPI 2.Active Clients
select 
	  count(distinct `client id`) as Active_Clients
from fact_loan 
where `loan status` = 'active';

-- KPI 3.New Clients
select 
    count(*) as New_Clients
from (
    select
        `Client id`,
       min(`Disbursement Date`) as FirstLoanDate
    from fact_loan
    group by `Client id`
) as Client_First_Loan
where FirstLoanDate >= '2015-01-01'
  and FirstLoanDate < '2024-01-01';
  
-- KPI 4.Client Retention Rate 
 select
    round(
        count(distinct c.`Client id`) * 100.0 /
        count(distinct p.`Client id`),
        2
    ) as client_retention_rate
from banking_analytics_master p
join banking_analytics_master c
    on p.`Client id` = c.`Client id`
    and c.`Disbursement Date` >= '2023-01-01'
    and c.`Disbursement Date` < '2024-01-01'
where p.`Disbursement Date` >= '2022-01-01'
  and p.`Disbursement Date` < '2023-01-01';
  
-- KPI 5.Total Loan Amount Disbursed 
select 
       concat(round(sum(`loan amount`)/1000000,2),'M') as Amount_disbursed
from fact_loan;

-- KPI 6.Total Funded Amount 
select
       concat(round(sum(`funded amount`)/1000000,2),'M') as Funded_Amount
from fact_loan;

-- KPi 7.Average Loan Size 
select 
       concat(round(avg(`loan amount`)/1000,2),'K') as Average_Amount
from fact_loan;

-- KPI 8.Loan Growth % 
with cte as (select sum(case when `Disbursement Date` >= '2015-01-01'
								   and `Disbursement Date` < '2024-01-01'
								   then `Loan Amount` else 0 end) as Total_Amount,
						  sum(case when `Disbursement Date` >= '2014-01-01'
								   and `Disbursement Date` < '2023-01-01'
								   then `Loan Amount` else 0 end) as Previous_Loan_Amount
			 from banking_analytics_master)
select concat(ceil((Total_Amount-previous_Loan_Amount)/Previous_Loan_Amount*100),'%')
                  as Loan_Growth from cte;
                  
-- KPI 9.Total Repayments Collected 
select 
		concat(round(sum(`total pymnt`)/1000000,2),'M') as Total_Repayment 
from fact_repayment;

-- KPI 10.Principal Recovery Rate 
with cte as ( select sum(`total rec prncp`) as Recovery_Rate,
					 sum(`loan amount`) as Loan_Amount
			  from fact_repayment as fr join fact_loan as fl on fr.`account id`=fl.`account id`)
select concat(round(Recovery_rate / Loan_Amount*100.0,2),'%')
                    as Principal_Recovery_Rate from cte;
                    
-- KPI 11.Interest Income 
select 
       concat(round(sum(`total rrec int`)/1000000,2),'M') as Interest_Income
from fact_repayment;

-- KPI 12.Default Rate 
with cte as ( select count(*) as Total_Default_Loan,
                     (select count(*) from fact_repayment) as Total_Loans 
                     from fact_repayment 
                     where `is default loan`='Y')
select  concat(round(Total_Default_Loan/Total_Loans*100,2),'%') as Default_Rate from cte;

-- KPI 13.Delinquency Rate
with cte as ( select count(*) as Total_Delinquent_Loan,
                     (select count(*) from fact_repayment) as Total_Loans 
                     from fact_repayment 
                     where `is delinquent loan`='Y')
select  concat(round(Total_Delinquent_Loan/Total_Loans*100,2),'%') as Delinquent_Rate from cte;

-- KPI 14.On-Time Repayment
with cte as ( select count(*) as On_Time_Repayments,
					 (select count(*) from fact_repayment) as Total_Repayments
	           from fact_repayment
               where `Repayment behavior`='On-Time')
select concat(round(On_Time_Repayments/Total_Repayments*100.0,2),'%') from cte;

-- KPI 15.Loan Distribution by Branch 
select 
       dm.`branch name` as Branch,
      concat(round(sum(fl.`loan amount`)/1000000,1),'M') as Total_Loan_Amount
from dim_branch as dm join fact_loan as fl on dm.`branchid`=fl.`branchid`
group by dm.`branch name`
order by Total_Loan_Amount desc;

-- KPI 16.Branch Performance Category Split
select 
		`Branch Performance Category`,
        concat(round(count(*) * 100 / (select count(*) from dim_branch),2),'%') as Total_Count
from dim_branch
group by `Branch Performance Category`;

-- KPI 17.Product-wise Loan Volume 
select
        dp.`purpose category` as Product_Category,
        concat(round(sum(fl.`loan amount`)/1000000,2),'M') as Total_Amount
from dim_product as dp join fact_loan as fl on dp.`product id`=fl.`product id`
group by dp.`purpose category`
order by sum(fl.`loan amount`) desc;

-- KPI 18.Product Profitability
select 
       dp.`purpose category` as Product_Category,
       concat(round(sum(fr.`total rrec int`)/1000000,2),'M') as Interest_Income
from dim_product as dp join fact_loan as fl on dp.`product id`=fl.`product id` join  fact_repayment as fr on fl.`account id`=fr.`account id`
group by dp.`purpose category`
order by sum(fr.`total rrec int`) desc;
       
 
        

                        
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  

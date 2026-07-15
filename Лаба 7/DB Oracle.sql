-- Построить с использованием конструкции MODEL прогноз месячного дохода по пользователям на следующий год,
-- учитывая долю стоимости оформленных ими туров относительно общего дохода

select * from PAYMENTS order by PAYMENT_DATE;

with sum_by_user_month(user_id, total_sum, month, year) as(
    select uc.user_id, sum(p.PAYMENT_AMOUNT), extract(MONTH from p.PAYMENT_DATE) month, extract(YEAR from p.PAYMENT_DATE) year
    from USER_CREDENTIALS uc inner join ORDERS o on uc.USER_ID = o.USER_ID
    inner join PAYMENTS p on o.ORDER_ID = p.ORDER_ID and p.PAYMENT_STATUS = 'completed'
    inner join TRAVEL_PACKAGES tp on tp.TRAVEL_PACKAGE_ID = o.TRAVEL_PACKAGE_ID
    group by uc.user_id, extract(MONTH from p.PAYMENT_DATE), extract(YEAR from p.PAYMENT_DATE)
),
sum_by_user_month_with_perc(user_id, total_user_sum, month, year, all_total_sum, percent) as(
    select user_id, total_sum, month, year, all_total_sum, round(total_sum / all_total_sum * 100, 2) from
    (select user_id, total_sum, month, year, sum(total_sum) over (partition by month, year) all_total_sum from sum_by_user_month) Buf
)
select user_id, month, year, total_user_sum from sum_by_user_month_with_perc
MODEL
    partition by (user_id)
    dimension by (month, year)
    measures (total_user_sum, percent)
    rules (total_user_sum[for month from 1 to 12 increment 1, 2026] = nvl(total_user_sum[cv(month), 2025], 0) * (nvl(percent[cv(month), 2025], 0) / 100 + 1))
order by user_id, month, year;




-- Рост, падение, рост продаж для каждого вида туров по месяцам
with total_sum_by_travel_package(travel_package_id, total_sum, month, year) as(
    select tp.TRAVEL_PACKAGE_ID, sum(p.PAYMENT_AMOUNT) total_sum, extract(MONTH from p.PAYMENT_DATE) month, extract(YEAR from p.PAYMENT_DATE) year
    from TRAVEL_PACKAGES tp inner join ORDERS o on o.TRAVEL_PACKAGE_ID = tp.TRAVEL_PACKAGE_ID
    inner join PAYMENTS p on p.ORDER_ID = o.ORDER_ID and p.PAYMENT_STATUS = 'completed'
    group by tp.TRAVEL_PACKAGE_ID, extract(MONTH from p.PAYMENT_DATE), extract(YEAR from p.PAYMENT_DATE)
)
select * from total_sum_by_travel_package
MATCH_RECOGNIZE(
    partition by travel_package_id
    order by year, month
    measures first(total_sum) as pa0,
             incr.total_sum as pa,
             decr.total_sum as pa2,
             incr2.total_sum as pa3
    one row per match
    pattern(str incr decr incr2)
    define
        str as total_sum = first(total_sum),
        incr as total_sum > PREV(total_sum),
        decr as total_sum < PREV(total_sum),
        incr2 as total_sum > PREV(total_sum)
)


select tp.TRAVEL_PACKAGE_ID, sum(p.PAYMENT_AMOUNT) total_sum, extract(MONTH from p.PAYMENT_DATE) month, extract(YEAR from p.PAYMENT_DATE) year
    from TRAVEL_PACKAGES tp inner join ORDERS o on o.TRAVEL_PACKAGE_ID = tp.TRAVEL_PACKAGE_ID
    inner join PAYMENTS p on p.ORDER_ID = o.ORDER_ID and p.PAYMENT_STATUS = 'completed'
    where o.TRAVEL_PACKAGE_ID = 39
    group by tp.TRAVEL_PACKAGE_ID, extract(MONTH from p.PAYMENT_DATE), extract(YEAR from p.PAYMENT_DATE)

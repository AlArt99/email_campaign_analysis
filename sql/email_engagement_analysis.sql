WITH account_message_table AS (
/* In current CTE are calculated message and account data, united and filtered by:
- Date
- Country
- Send interval of message for account
- If account is verified or not
- If user is subsribed to newsletter or not
*/
SELECT
    s.date,
    sp.country,
    a.send_interval,
    a.is_verified,
    a.is_unsubscribed,
    COUNT(a.id) AS account_cnt,
    0 AS sent_msg,
    0 AS open_msg,
    0 AS visit_msg
FROM `data-analytics-mate.DA.account` a
JOIN `data-analytics-mate.DA.account_session` acs
    ON a.id = acs.account_id
JOIN `data-analytics-mate.DA.session_params` sp
    ON acs.ga_session_id = sp.ga_session_id
JOIN `data-analytics-mate.DA.session` s
    ON acs.ga_session_id = s.ga_session_id
GROUP BY
    s.date,
    sp.country,
    a.send_interval,
    a.is_verified,
    a.is_unsubscribed

UNION ALL

SELECT
    DATE_ADD(s.date, INTERVAL es.sent_date DAY) as date,
    sp.country,
    a.send_interval,
    a.is_verified,
    a.is_unsubscribed,
    0 AS account_cnt,
    COUNT(es.id_message) AS sent_msg,
    COUNT(eo.id_message) AS open_msg,
    COUNT(ev.id_message) AS visit_msg
FROM `data-analytics-mate.DA.email_sent` es
LEFT JOIN `data-analytics-mate.DA.email_open` eo
    ON es.id_message = eo.id_message
LEFT JOIN `data-analytics-mate.DA.email_visit` ev
    ON es.id_message = ev.id_message
LEFT JOIN `data-analytics-mate.DA.account` a
    ON es.id_account = a.id
LEFT JOIN `data-analytics-mate.DA.account_session` acs
    ON a.id = acs.account_id
LEFT JOIN `data-analytics-mate.DA.session_params` sp
    ON acs.ga_session_id = sp.ga_session_id
LEFT JOIN `data-analytics-mate.DA.session` s
    ON acs.ga_session_id = s.ga_session_id
GROUP BY
    DATE_ADD(s.date, INTERVAL es.sent_date DAY),
    sp.country,
    a.send_interval,
    a.is_verified,
    a.is_unsubscribed
), 
total_ranking AS (
/* In current CTE are calculated with windows functions :
- Total amount of accounts by country
- Total amount of send message by country
*/
SELECT
    date,
    country,
    send_interval,
    is_verified,
    is_unsubscribed,
    account_cnt,
    sent_msg,
    open_msg,
    visit_msg,
    SUM(account_cnt) OVER (PARTITION BY country) AS total_country_account_cnt,
    SUM(sent_msg) OVER (PARTITION BY country) AS total_country_sent_cnt
FROM account_message_table 
),
ranked AS (
/* In current CTE are calculated with windows functions :
- Ranking with respect to total amount of accounts by country
- Ranking with respect to total amount of send message by country
*/
SELECT
    date,
    country,
    send_interval,
    is_verified,
    is_unsubscribed,
    account_cnt,
    sent_msg,
    open_msg,
    visit_msg,
    total_country_account_cnt,
    total_country_sent_cnt,
    DENSE_RANK() OVER(ORDER BY total_country_account_cnt DESC) AS rank_total_country_account_cnt,
    DENSE_RANK() OVER(ORDER BY total_country_sent_cnt DESC) AS rank_total_country_sent_cnt
FROM total_ranking
)
/*
In final SELECT statement selected:
TOP 10 countries by account count
TOP 10 countries by overall sent messages count
*/
SELECT *
FROM ranked
WHERE rank_total_country_account_cnt <= 10 
   OR rank_total_country_sent_cnt <= 10;

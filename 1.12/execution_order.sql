/* Find the top 10 companies from job posting 
where no.of posting >3000
Limit it only to us jobs*/

Select j.name,
    count(jp.job_id) as posting_count,
    
    from 
        job_postings_fact jp
    left join company_dim j
        on jp.company_id = j.company_id
    where 
    jp.job_country='United States'
    group by
     j.name
    having count(jp.job_id) > 3000
    order by
     posting_count desc
    limit 10;

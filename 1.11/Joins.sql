Select jp.job_id,
    jp.job_title_short,
    j.company_id
    from 
    job_postings_fact jp
    join company_dim j
    on jp.company_id = j.company_id
    limit 10;
create or replace view view_tualo_job_timetracker as 
select id,job_number, job_name, status from tualo_job where status in (select id from job_status where is_open=1) 
;

call fill_ds('view_tualo_job_timetracker');
call fill_ds_column('view_tualo_job_timetracker');
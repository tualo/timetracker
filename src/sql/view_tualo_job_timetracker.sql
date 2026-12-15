DELIMITER ;


CREATE OR REPLACE VIEW `view_artikelgruppen_ze` AS
select
    `artikelgruppen`.`gruppen_id` AS `gruppen_id`,
    concat(`artikelgruppen`.kurztext, ' - ', `artikelgruppen`.`gruppe`) AS `gruppe`
from
    `artikelgruppen`
where
    `artikelgruppen`.`use_in_time_entry` = 1;


alter table report_states 
add if not exists `is_open` tinyint(1) DEFAULT 0;

update report_states set is_open=1 where   id in (1,4);

create or replace view view_tualo_job_timetracker as 
with calculation as (
    select jobid, count(*) as calculation_count,
        case when count(*) = 1 then min(id) end as calculation_id
    from blg_hdr_calculation
    where state in (
        select id from report_states
        where is_open=1
    )
    group by jobid
)
select
    tualo_job.id,
    tualo_job.job_number,
    tualo_job.job_name,
    tualo_job.status,
    coalesce(calculation.calculation_count, 0) as calculation_count,
    calculation.calculation_id

from tualo_job
    left join calculation on tualo_job.id = calculation.jobid

where tualo_job.status in (select id from job_status where is_open=1)
;




call fill_ds('view_tualo_job_timetracker');
call fill_ds_column('view_tualo_job_timetracker');

SET FOREIGN_KEY_CHECKS=0;
INSERT INTO `ds` (`allowform`,`autosave`,`base_store_class`,`cachable`,`class_name`,`combined`,`default_pagesize`,`displayfield`,`existsreal`,`form_on_double_click`,`form_on_double_click_firsttab`,`form_to_panel`,`globalsearch`,`icon`,`listselectionmodel`,`listviewbaseclass`,`list_on_append`,`modelbaseclass`,`phpexporter`,`phpexporterfilename`,`searchany`,`searchfield`,`showactionbtn`,`sortdirection`,`sortfield`,`syncable`,`table_name`,`title`,`use_history`,`use_insert_for_update`) VALUES ('1','0','Tualo.DataSets.data.Store','0','ERP','0','1000','job_number','1','1','1','0','0','fa-solid fa-tags','cellmodel','Tualo.DataSets.ListView','0','Tualo.DataSets.model.Basic','XlsxWriter','view_tualo_job_timetracker {DATE} {TIME}','1','job_number','1','ASC','job_number','0','view_tualo_job_timetracker','Timetracker - Jobs','0','0') ON DUPLICATE KEY UPDATE `allowform`=values(`allowform`),`autosave`=values(`autosave`),`base_store_class`=values(`base_store_class`),`cachable`=values(`cachable`),`class_name`=values(`class_name`),`combined`=values(`combined`),`default_pagesize`=values(`default_pagesize`),`displayfield`=values(`displayfield`),`existsreal`=values(`existsreal`),`form_on_double_click`=values(`form_on_double_click`),`form_on_double_click_firsttab`=values(`form_on_double_click_firsttab`),`form_to_panel`=values(`form_to_panel`),`globalsearch`=values(`globalsearch`),`icon`=values(`icon`),`listselectionmodel`=values(`listselectionmodel`),`listviewbaseclass`=values(`listviewbaseclass`),`list_on_append`=values(`list_on_append`),`modelbaseclass`=values(`modelbaseclass`),`phpexporter`=values(`phpexporter`),`phpexporterfilename`=values(`phpexporterfilename`),`searchany`=values(`searchany`),`searchfield`=values(`searchfield`),`showactionbtn`=values(`showactionbtn`),`sortdirection`=values(`sortdirection`),`sortfield`=values(`sortfield`),`syncable`=values(`syncable`),`table_name`=values(`table_name`),`title`=values(`title`),`use_history`=values(`use_history`),`use_insert_for_update`=values(`use_insert_for_update`); 
INSERT IGNORE INTO `ds_column` (`character_maximum_length`,`column_key`,`column_name`,`column_type`,`data_type`,`default_max_value`,`default_min_value`,`deferedload`,`existsreal`,`fieldtype`,`is_generated`,`is_nullable`,`is_primary`,`numeric_precision`,`numeric_scale`,`privileges`,`syncable`,`table_name`,`writeable`) VALUES ('0','','calculation_count','bigint(21)','bigint','0','0','0','1','','NEVER','YES','0','19','0','select,insert,update,references','0','view_tualo_job_timetracker','1') ; 
INSERT IGNORE INTO `ds_column` (`character_maximum_length`,`column_key`,`column_name`,`column_type`,`data_type`,`default_max_value`,`default_min_value`,`deferedload`,`existsreal`,`fieldtype`,`is_generated`,`is_nullable`,`is_primary`,`numeric_precision`,`numeric_scale`,`privileges`,`syncable`,`table_name`,`writeable`) VALUES ('0','','calculation_id','bigint(20)','bigint','0','0','0','1','','NEVER','YES','0','19','0','select,insert,update,references','0','view_tualo_job_timetracker','1');
INSERT IGNORE INTO `ds_column` (`character_maximum_length`,`character_set_name`,`column_key`,`column_name`,`column_type`,`data_type`,`default_max_value`,`default_min_value`,`deferedload`,`existsreal`,`fieldtype`,`is_generated`,`is_nullable`,`is_primary`,`numeric_precision`,`numeric_scale`,`privileges`,`syncable`,`table_name`,`writeable`) VALUES ('36','utf8mb4','','id','varchar(36)','varchar','0','0','0','1','','NEVER','NO','0','0','0','select,insert,update,references','0','view_tualo_job_timetracker','1') ; 
INSERT IGNORE INTO `ds_column` (`character_maximum_length`,`character_set_name`,`column_key`,`column_name`,`column_type`,`data_type`,`default_max_value`,`default_min_value`,`deferedload`,`existsreal`,`fieldtype`,`is_generated`,`is_nullable`,`is_primary`,`numeric_precision`,`numeric_scale`,`privileges`,`syncable`,`table_name`,`writeable`) VALUES ('180','utf8mb4','','job_name','varchar(180)','varchar','0','0','0','1','','NEVER','YES','0','0','0','select,insert,update,references','0','view_tualo_job_timetracker','1') ; 
INSERT IGNORE INTO `ds_column` (`character_maximum_length`,`character_set_name`,`column_key`,`column_name`,`column_type`,`data_type`,`default_max_value`,`default_min_value`,`deferedload`,`existsreal`,`fieldtype`,`is_generated`,`is_nullable`,`is_primary`,`numeric_precision`,`numeric_scale`,`privileges`,`syncable`,`table_name`,`writeable`) VALUES ('60','utf8mb4','','job_number','varchar(60)','varchar','0','0','0','1','','NEVER','YES','0','0','0','select,insert,update,references','0','view_tualo_job_timetracker','1') ; 
INSERT IGNORE INTO `ds_column` (`character_maximum_length`,`column_key`,`column_name`,`column_type`,`data_type`,`default_max_value`,`default_min_value`,`deferedload`,`existsreal`,`fieldtype`,`is_generated`,`is_nullable`,`is_primary`,`numeric_precision`,`numeric_scale`,`privileges`,`syncable`,`table_name`,`writeable`) VALUES ('0','','status','int(11)','int','0','0','0','1','','NEVER','YES','0','10','0','select,insert,update,references','0','view_tualo_job_timetracker','1') ; 
INSERT IGNORE INTO `ds_column_list_label` (`active`,`align`,`column_name`,`config`,`editor`,`filterstore`,`flex`,`formatter`,`grouped`,`hidden`,`label`,`language`,`listfiltertype`,`position`,`renderer`,`summaryrenderer`,`summarytype`,`table_name`,`xtype`) VALUES ('1','start','calculation_count','{}','','','1','','0','0','calculation_count','DE','','999','','','','view_tualo_job_timetracker','gridcolumn') ; 
INSERT IGNORE INTO `ds_column_list_label` (`active`,`align`,`column_name`,`config`,`editor`,`filterstore`,`flex`,`formatter`,`grouped`,`hidden`,`label`,`language`,`listfiltertype`,`position`,`renderer`,`summaryrenderer`,`summarytype`,`table_name`,`xtype`) VALUES ('1','start','id','{}','','','1','','0','0','id','DE','','0','','','','view_tualo_job_timetracker','gridcolumn') ; 
INSERT IGNORE INTO `ds_column_list_label` (`active`,`align`,`column_name`,`config`,`editor`,`filterstore`,`flex`,`formatter`,`grouped`,`hidden`,`label`,`language`,`listfiltertype`,`position`,`renderer`,`summaryrenderer`,`summarytype`,`table_name`,`xtype`) VALUES ('1','start','job_name','{}','','','1','','0','0','job_name','DE','','2','','','','view_tualo_job_timetracker','gridcolumn') ; 
INSERT IGNORE INTO `ds_column_list_label` (`active`,`align`,`column_name`,`config`,`editor`,`filterstore`,`flex`,`formatter`,`grouped`,`hidden`,`label`,`language`,`listfiltertype`,`position`,`renderer`,`summaryrenderer`,`summarytype`,`table_name`,`xtype`) VALUES ('1','start','job_number','{}','','','1','','0','0','job_number','DE','','1','','','','view_tualo_job_timetracker','gridcolumn') ; 
INSERT IGNORE INTO `ds_column_list_label` (`active`,`align`,`column_name`,`config`,`editor`,`filterstore`,`flex`,`formatter`,`grouped`,`hidden`,`label`,`language`,`listfiltertype`,`position`,`renderer`,`summaryrenderer`,`summarytype`,`table_name`,`xtype`) VALUES ('1','start','status','{}','','','1','','0','0','status','DE','','3','','','','view_tualo_job_timetracker','gridcolumn') ; 
INSERT IGNORE INTO `ds_column_form_label` (`active`,`allowempty`,`column_name`,`fieldgroup`,`field_path`,`flex`,`hidden`,`label`,`language`,`position`,`table_name`,`xtype`) VALUES ('0','0','calculation_count','','Allgemein','1','1','calculation_count','DE','999','view_tualo_job_timetracker','displayfield') ; 
INSERT IGNORE INTO `ds_column_form_label` (`active`,`allowempty`,`column_name`,`fieldgroup`,`field_path`,`flex`,`hidden`,`label`,`language`,`position`,`table_name`,`xtype`) VALUES ('1','0','id','','Allgemein','1','0','id','DE','0','view_tualo_job_timetracker','displayfield') ; 
INSERT IGNORE INTO `ds_column_form_label` (`active`,`allowempty`,`column_name`,`fieldgroup`,`field_path`,`flex`,`hidden`,`label`,`language`,`position`,`table_name`,`xtype`) VALUES ('1','0','job_name','','Allgemein','1','0','job_name','DE','2','view_tualo_job_timetracker','displayfield') ; 
INSERT IGNORE INTO `ds_column_form_label` (`active`,`allowempty`,`column_name`,`fieldgroup`,`field_path`,`flex`,`hidden`,`label`,`language`,`position`,`table_name`,`xtype`) VALUES ('1','0','job_number','','Allgemein','1','0','job_number','DE','1','view_tualo_job_timetracker','displayfield') ; 
INSERT IGNORE INTO `ds_column_form_label` (`active`,`allowempty`,`column_name`,`fieldgroup`,`field_path`,`flex`,`hidden`,`label`,`language`,`position`,`table_name`,`xtype`) VALUES ('1','0','status','','Allgemein','1','0','status','DE','3','view_tualo_job_timetracker','displayfield') ; 
INSERT INTO `ds_dropdownfields` (`additional_config`,`additional_fields`,`displayfield`,`idfield`,`name`,`table_name`) VALUES ('{}','["job_name","calculation_count","calculation_id"]','job_number','id','id','view_tualo_job_timetracker') ON DUPLICATE KEY UPDATE `additional_fields`=values(`additional_fields`);
INSERT IGNORE INTO `ds_access` (`append`,`delete`,`read`,`role`,`table_name`,`write`) VALUES ('0','0','0','_default_','view_tualo_job_timetracker','0') ; 
INSERT IGNORE INTO `ds_access` (`append`,`delete`,`read`,`role`,`table_name`,`write`) VALUES ('0','0','1','administration','view_tualo_job_timetracker','0') ; 
REPLACE INTO `docsystem_ds` (`table_name`) VALUES ('view_tualo_job_timetracker') ; 
REPLACE INTO `docsystem_ds_column` (`column_name`,`id`,`table_name`) VALUES ('calculation_count','8140e74b-f5be-11f1-8964-be0a56949202','view_tualo_job_timetracker') ; 
REPLACE INTO `docsystem_ds_column` (`column_name`,`id`,`table_name`) VALUES ('id','8140e7eb-f5be-11f1-8964-be0a56949202','view_tualo_job_timetracker') ; 
REPLACE INTO `docsystem_ds_column` (`column_name`,`id`,`table_name`) VALUES ('job_name','8140e818-f5be-11f1-8964-be0a56949202','view_tualo_job_timetracker') ; 
REPLACE INTO `docsystem_ds_column` (`column_name`,`id`,`table_name`) VALUES ('job_number','8140e83a-f5be-11f1-8964-be0a56949202','view_tualo_job_timetracker') ; 
REPLACE INTO `docsystem_ds_column` (`column_name`,`id`,`table_name`) VALUES ('status','8140e89f-f5be-11f1-8964-be0a56949202','view_tualo_job_timetracker') ; 
SET FOREIGN_KEY_CHECKS=1;
DELIMITER ;


create or replace view view_tualo_job_calculation_timetracker as 
select 
    blg_hdr_calculation.id,
    blg_hdr_calculation.document_name,
    tualo_job.id as job_id,
    tualo_job.job_number, 
    tualo_job.job_name, 
    tualo_job.status

from 
    tualo_job 
    join blg_hdr_calculation on tualo_job.id = blg_hdr_calculation.jobid
    and blg_hdr_calculation.state in (
        select id from report_states
        where is_open=1
    )
    and tualo_job.status in (select id from job_status where is_open=1) 
;   




call fill_ds('view_tualo_job_calculation_timetracker');
call fill_ds_column('view_tualo_job_calculation_timetracker');



SET FOREIGN_KEY_CHECKS=0;
INSERT INTO `ds` (`allowform`,`autosave`,`base_store_class`,`cachable`,`class_name`,`combined`,`default_pagesize`,`displayfield`,`existsreal`,`form_on_double_click`,`form_on_double_click_firsttab`,`form_to_panel`,`globalsearch`,`icon`,`listselectionmodel`,`listviewbaseclass`,`list_on_append`,`modelbaseclass`,`phpexporter`,`phpexporterfilename`,`searchany`,`searchfield`,`showactionbtn`,`sortdirection`,`sortfield`,`syncable`,`table_name`,`title`,`use_history`,`use_insert_for_update`) VALUES ('1','0','Tualo.DataSets.data.Store','0','ERP','0','1000','document_name','1','1','1','0','0','fa-solid fa-tags','cellmodel','Tualo.DataSets.ListView','0','Tualo.DataSets.model.Basic','XlsxWriter','view_tualo_job_calculation_timetracker {DATE} {TIM','1','document_name','1','ASC','id','0','view_tualo_job_calculation_timetracker','Zeiterfassung: Kalkulationen DD','0','0') ON DUPLICATE KEY UPDATE `allowform`=values(`allowform`),`autosave`=values(`autosave`),`base_store_class`=values(`base_store_class`),`cachable`=values(`cachable`),`class_name`=values(`class_name`),`combined`=values(`combined`),`default_pagesize`=values(`default_pagesize`),`displayfield`=values(`displayfield`),`existsreal`=values(`existsreal`),`form_on_double_click`=values(`form_on_double_click`),`form_on_double_click_firsttab`=values(`form_on_double_click_firsttab`),`form_to_panel`=values(`form_to_panel`),`globalsearch`=values(`globalsearch`),`icon`=values(`icon`),`listselectionmodel`=values(`listselectionmodel`),`listviewbaseclass`=values(`listviewbaseclass`),`list_on_append`=values(`list_on_append`),`modelbaseclass`=values(`modelbaseclass`),`phpexporter`=values(`phpexporter`),`phpexporterfilename`=values(`phpexporterfilename`),`searchany`=values(`searchany`),`searchfield`=values(`searchfield`),`showactionbtn`=values(`showactionbtn`),`sortdirection`=values(`sortdirection`),`sortfield`=values(`sortfield`),`syncable`=values(`syncable`),`table_name`=values(`table_name`),`title`=values(`title`),`use_history`=values(`use_history`),`use_insert_for_update`=values(`use_insert_for_update`); 
INSERT IGNORE INTO `ds_column` (`character_maximum_length`,`character_set_name`,`column_key`,`column_name`,`column_type`,`data_type`,`default_max_value`,`default_min_value`,`deferedload`,`existsreal`,`fieldtype`,`is_generated`,`is_nullable`,`is_primary`,`numeric_precision`,`numeric_scale`,`privileges`,`syncable`,`table_name`,`writeable`) VALUES ('240','utf8mb4','','document_name','varchar(240)','varchar','0','0','0','1','','NEVER','YES','0','0','0','select,insert,update,references','0','view_tualo_job_calculation_timetracker','1') ; 
INSERT IGNORE INTO `ds_column` (`character_maximum_length`,`column_key`,`column_name`,`column_type`,`data_type`,`default_max_value`,`default_min_value`,`deferedload`,`existsreal`,`fieldtype`,`is_generated`,`is_nullable`,`is_primary`,`numeric_precision`,`numeric_scale`,`privileges`,`syncable`,`table_name`,`writeable`) VALUES ('0','','id','bigint(20)','bigint','0','0','0','1','','NEVER','NO','0','19','0','select,insert,update,references','0','view_tualo_job_calculation_timetracker','1') ; 
INSERT IGNORE INTO `ds_column` (`character_maximum_length`,`character_set_name`,`column_key`,`column_name`,`column_type`,`data_type`,`default_max_value`,`default_min_value`,`deferedload`,`existsreal`,`fieldtype`,`is_generated`,`is_nullable`,`is_primary`,`numeric_precision`,`numeric_scale`,`privileges`,`syncable`,`table_name`,`writeable`) VALUES ('36','utf8mb4','','job_id','varchar(36)','varchar','0','0','0','1','','NEVER','NO','0','0','0','select,insert,update,references','0','view_tualo_job_calculation_timetracker','1');
INSERT IGNORE INTO `ds_column` (`character_maximum_length`,`character_set_name`,`column_key`,`column_name`,`column_type`,`data_type`,`default_max_value`,`default_min_value`,`deferedload`,`existsreal`,`fieldtype`,`is_generated`,`is_nullable`,`is_primary`,`numeric_precision`,`numeric_scale`,`privileges`,`syncable`,`table_name`,`writeable`) VALUES ('180','utf8mb4','','job_name','varchar(180)','varchar','0','0','0','1','','NEVER','YES','0','0','0','select,insert,update,references','0','view_tualo_job_calculation_timetracker','1') ; 
INSERT IGNORE INTO `ds_column` (`character_maximum_length`,`character_set_name`,`column_key`,`column_name`,`column_type`,`data_type`,`default_max_value`,`default_min_value`,`deferedload`,`existsreal`,`fieldtype`,`is_generated`,`is_nullable`,`is_primary`,`numeric_precision`,`numeric_scale`,`privileges`,`syncable`,`table_name`,`writeable`) VALUES ('60','utf8mb4','','job_number','varchar(60)','varchar','0','0','0','1','','NEVER','YES','0','0','0','select,insert,update,references','0','view_tualo_job_calculation_timetracker','1') ; 
INSERT IGNORE INTO `ds_column` (`character_maximum_length`,`column_key`,`column_name`,`column_type`,`data_type`,`default_max_value`,`default_min_value`,`deferedload`,`existsreal`,`fieldtype`,`is_generated`,`is_nullable`,`is_primary`,`numeric_precision`,`numeric_scale`,`privileges`,`syncable`,`table_name`,`writeable`) VALUES ('0','','status','int(11)','int','0','0','0','1','','NEVER','YES','0','10','0','select,insert,update,references','0','view_tualo_job_calculation_timetracker','1') ; 
INSERT IGNORE INTO `ds_column_list_label` (`active`,`align`,`column_name`,`config`,`editor`,`filterstore`,`flex`,`formatter`,`grouped`,`hidden`,`label`,`language`,`listfiltertype`,`position`,`renderer`,`summaryrenderer`,`summarytype`,`table_name`,`xtype`) VALUES ('1','left','document_name','{}','','','1','','0','0','Dokument','DE','','1','','','','view_tualo_job_calculation_timetracker','gridcolumn') ; 
INSERT IGNORE INTO `ds_column_list_label` (`active`,`align`,`column_name`,`config`,`editor`,`filterstore`,`flex`,`formatter`,`grouped`,`hidden`,`label`,`language`,`listfiltertype`,`position`,`renderer`,`summaryrenderer`,`summarytype`,`table_name`,`xtype`) VALUES ('1','left','id','{}','','','1','','0','0','Kalkulation','DE','','0','','','','view_tualo_job_calculation_timetracker','gridcolumn') ; 
INSERT IGNORE INTO `ds_column_list_label` (`active`,`align`,`column_name`,`config`,`editor`,`filterstore`,`flex`,`formatter`,`grouped`,`hidden`,`label`,`language`,`listfiltertype`,`position`,`renderer`,`summaryrenderer`,`summarytype`,`table_name`,`xtype`) VALUES ('1','left','job_name','{}','','','1','','0','0','Job-Name','DE','','3','','','','view_tualo_job_calculation_timetracker','gridcolumn') ; 
INSERT IGNORE INTO `ds_column_list_label` (`active`,`align`,`column_name`,`config`,`editor`,`filterstore`,`flex`,`formatter`,`grouped`,`hidden`,`label`,`language`,`listfiltertype`,`position`,`renderer`,`summaryrenderer`,`summarytype`,`table_name`,`xtype`) VALUES ('1','left','job_number','{}','','','1','','0','0','Job-Nummer','DE','','2','','','','view_tualo_job_calculation_timetracker','gridcolumn') ; 
INSERT IGNORE INTO `ds_column_list_label` (`active`,`align`,`column_name`,`config`,`editor`,`filterstore`,`flex`,`formatter`,`grouped`,`hidden`,`label`,`language`,`listfiltertype`,`position`,`renderer`,`summaryrenderer`,`summarytype`,`table_name`,`xtype`) VALUES ('1','left','status','{}','','','1','','0','0','Status','DE','','4','','','','view_tualo_job_calculation_timetracker','gridcolumn') ; 
INSERT IGNORE INTO `ds_column_form_label` (`active`,`allowempty`,`column_name`,`fieldgroup`,`field_path`,`flex`,`hidden`,`label`,`language`,`position`,`table_name`,`xtype`) VALUES ('1','0','document_name','','Allgemein/Angaben','1','0','Dokument','DE','1','view_tualo_job_calculation_timetracker','displayfield') ; 
INSERT IGNORE INTO `ds_column_form_label` (`active`,`allowempty`,`column_name`,`fieldgroup`,`field_path`,`flex`,`hidden`,`label`,`language`,`position`,`table_name`,`xtype`) VALUES ('1','0','id','','Allgemein/Angaben','1','0','Kalkulation','DE','0','view_tualo_job_calculation_timetracker','displayfield') ; 
INSERT IGNORE INTO `ds_column_form_label` (`active`,`allowempty`,`column_name`,`fieldgroup`,`field_path`,`flex`,`hidden`,`label`,`language`,`position`,`table_name`,`xtype`) VALUES ('1','0','job_name','','Allgemein/Angaben','1','0','Job-Name','DE','3','view_tualo_job_calculation_timetracker','displayfield') ; 
INSERT IGNORE INTO `ds_column_form_label` (`active`,`allowempty`,`column_name`,`fieldgroup`,`field_path`,`flex`,`hidden`,`label`,`language`,`position`,`table_name`,`xtype`) VALUES ('1','0','job_number','','Allgemein/Angaben','1','0','Job-Nummer','DE','2','view_tualo_job_calculation_timetracker','displayfield') ; 
INSERT IGNORE INTO `ds_column_form_label` (`active`,`allowempty`,`column_name`,`fieldgroup`,`field_path`,`flex`,`hidden`,`label`,`language`,`position`,`table_name`,`xtype`) VALUES ('1','0','status','','Allgemein/Angaben','1','0','Status','DE','4','view_tualo_job_calculation_timetracker','displayfield') ; 
INSERT INTO `ds_dropdownfields` (`additional_config`,`additional_fields`,`displayfield`,`idfield`,`name`,`table_name`) VALUES ('{}','["job_id"]','document_name','id','id','view_tualo_job_calculation_timetracker') ON DUPLICATE KEY UPDATE `additional_fields`=values(`additional_fields`);
INSERT IGNORE INTO `ds_access` (`append`,`delete`,`read`,`role`,`table_name`,`write`) VALUES ('0','0','0','_default_','view_tualo_job_calculation_timetracker','0') ; 
INSERT INTO `ds_access` (`append`,`delete`,`read`,`role`,`table_name`,`write`) VALUES ('0','0','1','administration','view_tualo_job_calculation_timetracker','0') ON DUPLICATE KEY UPDATE `read`=values(`read`);
REPLACE INTO `docsystem_ds` (`table_name`) VALUES ('view_tualo_job_calculation_timetracker') ; 
SET FOREIGN_KEY_CHECKS=1;
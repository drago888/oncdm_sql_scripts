--------Populate Common---------------------------------------------------------------
-- Reason for only deleting certain s_no
-- as each table could have more than 1 file, thus deleting only records for those files
-- eg rft_xls_metadata_det_condition consists of 4 files. 
/*
DROP TABLE saybeetan.rft_xls_Metadata_det_common_bk purge;
CREATE TABLE saybeetan.rft_xls_Metadata_det_common_bk as
SELECT * FROM saybeetan.rft_xls_Metadata_det_common;
*/

create table saybeetan.rft_xls_Metadata_det_common_20260721 as
select *
from saybeetan.rft_xls_Metadata_det_common;

truncate table saybeetan.rft_xls_Metadata_det_common;

-- 11690
select count(1)
from saybeetan.rft_xls_Metadata_det_common;

-- 9128
select count(1)-11690
from saybeetan.rft_xls_Metadata_det_common;

-- 9176
select count(1)-11690-9128
from saybeetan.rft_xls_Metadata_det_common;

-- 4260
select count(1)-11690-9128-9176
from saybeetan.rft_xls_Metadata_det_common;


--select min(s_no), max(s_no)from saybeetan.rft_xls_Metadata_det_common

---Populate Condition -------------------------------------------------------------------
/*
DROP TABLE saybeetan.rft_xls_Metadata_det_condition_bk purge;
CREATE TABLE saybeetan.rft_xls_Metadata_det_condition_bk as
SELECT * FROM saybeetan.rft_xls_Metadata_det_condition;
*/
--TRUNCATE TABLE saybeetan.rft_xls_Metadata_det_condition; 

create table saybeetan.rft_xls_metadata_det_condition_20260323 as
select *
from saybeetan.rft_xls_metadata_det_condition;

truncate table saybeetan.rft_xls_metadata_det_condition;

-- 2618
select count(1)
from saybeetan.rft_xls_metadata_det_condition;



-----Populate Operation----------------------------------------------- 
/*DROP TABLE rft_xls_Metadata_det_operation_bk purge;
CREATE TABLE rft_xls_Metadata_det_operation_bk as
SELECT * FROM rft_xls_Metadata_det_operation;
TRUNCATE TABLE rft_xls_Metadata_det_operation;*/

/*
DROP TABLE saybeetan.rft_xls_Metadata_det_operation_bk purge;
CREATE TABLE saybeetan.rft_xls_Metadata_det_operation_bk as
SELECT * FROM saybeetan.rft_xls_Metadata_det_operation;
*/

create table saybeetan.rft_xls_Metadata_det_operation_20260721 as
SELECT * FROM saybeetan.rft_xls_Metadata_det_operation;

delete 
FROM saybeetan.rft_xls_Metadata_det_operation a
WHERE a.S_NO <10000;

commit;

truncate table saybeetan.rft_xls_Metadata_det_operation;

-- 9156
select count(1)
from saybeetan.rft_xls_Metadata_det_operation;
  
-- 2647
select count(1) - 9156
from saybeetan.rft_xls_Metadata_det_operation;

-- 476
select count(1) - 9156 - 2647
from saybeetan.rft_xls_Metadata_det_operation;

----Populate Financial--------------------------------------------
/*
DROP TABLE saybeetan.rft_xls_Metadata_det_financial_bk purge;
CREATE TABLE saybeetan.rft_xls_Metadata_det_financial_bk as
SELECT * FROM saybeetan.rft_xls_Metadata_det_financial;
*/

/*
--For Financial 1
DELETE FROM saybeetan.rft_xls_Metadata_det_financial
WHERE S_NO <5000;  
COMMIT; 
--For Financial 2 
DELETE FROM saybeetan.rft_xls_Metadata_det_financial
WHERE S_NO >=5000; 
COMMIT;
*/

create table saybeetan.rft_xls_Metadata_det_financial_20260318 as
select *
from saybeetan.rft_xls_Metadata_det_financial;

truncate table saybeetan.rft_xls_Metadata_det_financial;

-- 3636
select count(1)
from saybeetan.rft_xls_Metadata_det_financial;

-- 2800
select count(1) - 3636
from saybeetan.rft_xls_Metadata_det_financial;


----Populate Person------------------------------------------------------------------- 
/*DROP TABLE rft_xls_Metadata_det_person_bk purge;
CREATE TABLE rft_xls_Metadata_det_person_bk as
SELECT * FROM rft_xls_Metadata_det_person; 
TRUNCATE TABLE rft_xls_Metadata_det_person;*/    

/*
DROP TABLE saybeetan.rft_xls_Metadata_det_person_bk purge;
CREATE TABLE saybeetan.rft_xls_Metadata_det_person_bk as
SELECT * FROM saybeetan.rft_xls_Metadata_det_person;
*/

create table saybeetan.rft_xls_Metadata_det_person_20260318 as
SELECT * FROM saybeetan.rft_xls_Metadata_det_person;

truncate table saybeetan.rft_xls_Metadata_det_person;

delete from saybeetan.rft_xls_Metadata_det_person
where s_no < 20000;

commit;

select count(1)
from saybeetan.rft_xls_Metadata_det_person;

----Medication---------
/*DROP TABLE rft_xls_Metadata_det_medication_bk purge;
CREATE TABLE rft_xls_Metadata_det_medication_bk as
SELECT * FROM rft_xls_Metadata_det_medication; 
TRUNCATE TABLE rft_xls_Metadata_det_medication;*/  

/*
DROP TABLE saybeetan.rft_xls_Metadata_det_medication_bk purge;
CREATE TABLE saybeetan.rft_xls_Metadata_det_medication_bk as
SELECT * FROM saybeetan.rft_xls_Metadata_det_medication;
*/

create table saybeetan.rft_xls_Metadata_det_medication_20260323 as
SELECT * FROM saybeetan.rft_xls_Metadata_det_medication;

truncate table saybeetan.rft_xls_Metadata_det_medication;

-- 6692 
select count(1)
from saybeetan.rft_xls_Metadata_det_medication;

-- 4481
select count(1) - 6692
from saybeetan.rft_xls_Metadata_det_medication;

select *
from saybeetan.rft_xls_Metadata_det_medication
where s_no is null;

delete from saybeetan.rft_xls_Metadata_det_medication
where s_no is null;

commit;

------Populate Procedure---------
/*DROP TABLE rft_xls_Metadata_det_procedure_bk purge; 
CREATE TABLE rft_xls_Metadata_det_procedure_bk as
SELECT * FROM rft_xls_Metadata_det_procedure; 
TRUNCATE TABLE rft_xls_Metadata_det_procedure;*/   

/*
DROP TABLE saybeetan.rft_xls_Metadata_det_procedure_bk purge;
CREATE TABLE saybeetan.rft_xls_Metadata_det_procedure_bk as
SELECT * FROM saybeetan.rft_xls_Metadata_det_procedure;
*/

create table saybeetan.rft_xls_Metadata_det_procedure_20260721 as
SELECT * FROM saybeetan.rft_xls_Metadata_det_procedure;

truncate table saybeetan.rft_xls_Metadata_det_procedure;

-- 6804
select count(1)
from saybeetan.rft_xls_Metadata_det_procedure;

-- 2352
select count(1) - 6804
from saybeetan.rft_xls_Metadata_det_procedure;

---Populate clinical Charting -------------------------------------------------------------------
/*
DROP TABLE saybeetan.rft_xls_Metadata_det_clinicalcharting_bk purge;
CREATE TABLE saybeetan.rft_xls_Metadata_det_clinicalcharting_bk as
SELECT * FROM saybeetan.rft_xls_Metadata_det_clinicalcharting;
*/
--TRUNCATE TABLE saybeetan.rft_xls_Metadata_det_clinicalcharting; 
   

create table saybeetan.rft_xls_Metadata_det_clinicalcharting_20260323 as
select *
from saybeetan.rft_xls_Metadata_det_clinicalcharting; 

truncate table saybeetan.rft_xls_Metadata_det_clinicalcharting; 

-- 1694
select count(1)
from saybeetan.rft_xls_Metadata_det_clinicalcharting; 

-- 728
select count(1) - 1694
from saybeetan.rft_xls_Metadata_det_clinicalcharting; 
 
---Populate Appointment -------------------------------------------------------------------
/*
DROP TABLE saybeetan.rft_xls_Metadata_det_appointment_bk purge;
CREATE TABLE saybeetan.rft_xls_Metadata_det_appointment_bk as
SELECT * FROM saybeetan.rft_xls_Metadata_det_appointment;
*/
--TRUNCATE TABLE saybeetan.rft_xls_Metadata_det_appointment; 

create table saybeetan.rft_xls_Metadata_det_appointment_20260323 as
select * from saybeetan.rft_xls_Metadata_det_appointment; 

truncate table saybeetan.rft_xls_Metadata_det_appointment; 

-- 4620
select count(1)
from saybeetan.rft_xls_Metadata_det_appointment; 

--   saybeetan.rft_xls_metadata_det_interim_vw
select *
from saybeetan.rft_xls_metadata_det_interim_vw;

----Populate Domain and SubDomain reference table-----------------------------------------
create table saybeetan.rft_dai_domain_code_20260918 as
select *
from saybeetan.rft_dai_domain_code;

--truncate table saybeetan.rft_dai_domain_code;

----- Populate interim table -----------------
create table saybeetan.rft_xls_Metadata_det_interim_vw_20260918 as
select *
from saybeetan.rft_xls_Metadata_det_interim_vw;

--truncate table saybeetan.rft_xls_Metadata_det_interim_vw;

------------------------------------------------------------------------------------------
--  **********************************************************************************
--  This is to be run everytime (for reference table sub_domain_sort_key)
--  **********************************************************************************
------------------------------------------------------------------------------------------

-- auto sort reference tables by sub_domain_name
-- reference domain, sub_domain_name, change sub_domain_sort_key
MERGE INTO saybeetan.rft_dai_domain_code a
USING (   
    select a.*, row_number() over ( partition by domain_cd
                                    order by trim(upper(sub_domain))) row_no
    from saybeetan.rft_dai_domain_code a
    where trim(upper(domain_cd)) = 'ZZ'
    order by trim(upper(sub_domain))
) b
ON (a.domain_cd = b.domain_cd and a.sub_domain_cd = b.sub_domain_cd)
WHEN MATCHED THEN
    UPDATE SET 
               a.sub_domain_sort_key = b.row_no;
               
commit;

----------------------------------------
-- end of run for reference table sub_domain_sort_key
-----------------------------------------

-- Added by NKL 20251110
-- If Initial_load_date is null, update to sysdate
select *
from saybeetan.RFT_XLS_METADATA_DET_APPOINTMENT
where initial_load_date is null;

update saybeetan.RFT_XLS_METADATA_DET_APPOINTMENT
set initial_load_date = sysdate
where initial_load_date is null;

commit;

select *
from saybeetan.RFT_XLS_METADATA_DET_ARC
where initial_load_date is null;

update saybeetan.RFT_XLS_METADATA_DET_ARC
set initial_load_date = sysdate
where initial_load_date is null;

commit;

select *
from saybeetan.RFT_XLS_METADATA_DET_CLINICALCHARTING
where initial_load_date is null;

update saybeetan.RFT_XLS_METADATA_DET_CLINICALCHARTING
set initial_load_date = sysdate
where initial_load_date is null;

commit;

select *
from saybeetan.RFT_XLS_METADATA_DET_COMMON
where initial_load_date is null;

update saybeetan.RFT_XLS_METADATA_DET_COMMON
set initial_load_date = sysdate
where initial_load_date is null;

commit;

select *
from saybeetan.RFT_XLS_METADATA_DET_CONDITION
where initial_load_date is null;

update saybeetan.RFT_XLS_METADATA_DET_CONDITION
set initial_load_date = sysdate
where initial_load_date is null;

commit;

select *
from saybeetan.RFT_XLS_METADATA_DET_FINANCIAL
where initial_load_date is null;

update saybeetan.RFT_XLS_METADATA_DET_FINANCIAL
set initial_load_date = sysdate
where initial_load_date is null;

commit;

select *
from saybeetan.RFT_XLS_METADATA_DET_MEDICATION
where initial_load_date is null;

update saybeetan.RFT_XLS_METADATA_DET_MEDICATION
set initial_load_date = sysdate
where initial_load_date is null;

commit;

select *
from saybeetan.RFT_XLS_METADATA_DET_OPERATION
where initial_load_date is null;

update saybeetan.RFT_XLS_METADATA_DET_OPERATION
set initial_load_date = sysdate
where initial_load_date is null;

commit;

select *
from saybeetan.RFT_XLS_METADATA_DET_PERSON
where initial_load_date is null;

update saybeetan.RFT_XLS_METADATA_DET_PERSON
set initial_load_date = sysdate
where initial_load_date is null;

commit;

select *
from saybeetan.RFT_XLS_METADATA_DET_PROCEDURE
where initial_load_date is null;

update saybeetan.RFT_XLS_METADATA_DET_PROCEDURE
set initial_load_date = sysdate
where initial_load_date is null;

select *
from saybeetan.rft_dai_domain_code   
where initial_load_date is null;

update saybeetan.rft_dai_domain_code  
set initial_load_date = sysdate
where initial_load_date is null;

commit;

select *
from saybeetan.rft_xls_metadata_det_interim_vw
where initial_load_date is null;

update saybeetan.rft_xls_metadata_det_interim_vw
set initial_load_date = sysdate
where initial_load_date is null;

commit;

select *
from saybeetan.rft_xls_Metadata_det_person
where initial_load_date > load_date;

update saybeetan.rft_xls_Metadata_det_person
set initial_load_date = load_date
where initial_load_date > load_date;

commit;

select *
from saybeetan.rft_xls_Metadata_det_common
where initial_load_date > load_date;

update saybeetan.rft_xls_Metadata_det_common
set initial_load_date = load_date
where initial_load_date > load_date;

commit;

select *
from saybeetan.rft_xls_Metadata_det_condition 
where initial_load_date > load_date;

update saybeetan.rft_xls_Metadata_det_condition 
set initial_load_date = load_date
where initial_load_date > load_date;

commit;

select *
from saybeetan.rft_xls_Metadata_det_operation 
where initial_load_date > load_date;

update saybeetan.rft_xls_Metadata_det_operation 
set initial_load_date = load_date
where initial_load_date > load_date;

commit;

select *
from saybeetan.rft_xls_Metadata_det_financial
where initial_load_date > load_date;

update saybeetan.rft_xls_Metadata_det_financial 
set initial_load_date = load_date
where initial_load_date > load_date;

commit;

select *
from saybeetan.rft_xls_Metadata_det_medication 
where initial_load_date > load_date;

update saybeetan.rft_xls_Metadata_det_medication 
set initial_load_date = load_date
where initial_load_date > load_date;

commit;

select *
from saybeetan.rft_xls_Metadata_det_procedure 
where initial_load_date > load_date;

update saybeetan.rft_xls_Metadata_det_procedure 
set initial_load_date = load_date
where initial_load_date > load_date;

commit;

select *
from saybeetan.rft_xls_Metadata_det_clinicalcharting 
where initial_load_date > load_date;

update saybeetan.rft_xls_Metadata_det_clinicalcharting 
set initial_load_date = load_date
where initial_load_date > load_date;

commit;

select *
from saybeetan.rft_xls_Metadata_det_appointment 
where initial_load_date > load_date;

update saybeetan.rft_xls_Metadata_det_appointment 
set initial_load_date = load_date
where initial_load_date > load_date;

select *
from saybeetan.rft_dai_domain_code   
where initial_load_date > load_date;

update saybeetan.rft_dai_domain_code  
set initial_load_date = sysdate
where initial_load_date > load_date;

select *
from saybeetan.rft_dai_domain_code   
where load_date is null;

update saybeetan.rft_dai_domain_code  
set load_date = initial_load_date
where load_date is null;

select *
from saybeetan.rft_xls_Metadata_det_interim_vw   
where initial_load_date > load_date;

update saybeetan.rft_xls_Metadata_det_interim_vw  
set initial_load_date = sysdate
where initial_load_date > load_date;

select *
from saybeetan.rft_xls_Metadata_det_interim_vw   
where load_date is null;

update saybeetan.rft_xls_Metadata_det_interim_vw  
set load_date = initial_load_date
where load_date is null;

/*
update saybeetan.rft_xls_Metadata_det_interim_vw  
set load_date = sysdate;

commit;
*/


-- end of addition
    
----------------------------------------------------------------------------------------------------------------------------------------------------
-- for all the below change select a.s_no, a.domain_cd, a.domain to
-- select a.s_no, a.domain_cd, b.domain  (changed by NKL)
--generate Person 1 and export to xls  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,b.SUB_DOMAIN_CD,a.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb, a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_person a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO < 20000
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 

--generate Person 2 and export to xls  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,b.SUB_DOMAIN_CD,a.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_person a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO >=20000 
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 


--generate Common 1 and export to xls  for data element from 1 to 10444
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_common a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO < 20001
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 
 

--generate Common 2 and export to xls  for data element from 1 to 10444
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_common a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO >= 20001 and a.S_NO < 30001
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 

--generate Common 3 and export to xls  for data element 
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_common a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO >= 30001 and a.s_no < 40001
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 

--generate Common 4 and export to xls  for data element 
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_common a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO >= 40001 
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 

--generate Condition and export to xls  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_condition a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 
          
--generate Operation 1 and export to xls  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_operation a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO <10000
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 
 
--generate Operation 2 and export to xls  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_operation a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO >=10000 AND a.S_NO < 20000
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 

--generate Operation 3 and export to xls  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_operation a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO >=20000 and a.S_NO < 30000
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 

--generate Operation 4 and export to xls  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_operation a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO >=30000 
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 


--generate Financial 1 and export to xls for data element from 1 to 4999
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_financial a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO <5000
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 
  
--generate Financial 2 and export to xls for data element from 5000 to ...
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_financial a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO >= 5000 
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 
 
--generate Medication 1 and export to xls  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_medication a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO <7000  
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 

--generate Medication 2 and export to xls  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_medication a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO >=20000
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 
                   
--generate Procedure 1 and export to xls  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_procedure a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO <10000
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 
 
--generate Procedure 2 and export to xls  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_procedure a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE a.S_NO >=10000
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 
               
--generate ClinicalCharting 1 export to xls  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED 
FROM saybeetan.rft_xls_Metadata_det_clinicalcharting a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE S_NO <20001
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 
        
    
--generate ClinicalCharting 2 export to xls  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED 
FROM saybeetan.rft_xls_Metadata_det_clinicalcharting a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
WHERE S_NO >=20001
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 


--generate appointment and export to xls--------------------  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_appointment a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 

--generate interim view and export to xls--------------------  
SELECT a.S_NO,a.DOMAIN_CD,b.DOMAIN,a.SUB_DOMAIN_NO,a.SUB_DOMAIN_CD,b.SUB_DOMAIN,a.SOURCE_NO,a.SOURCE_NAME,a.TABLE_NO,a.TABLE_NAME,a.COLUMN_ID,a.COLUMN_NAME,
a.ELEMENT_CD,a.HIGHLIGHT,a.BIZ_ELEMENT_NAME,a.logical_element_name,a.COL_LEN,a.QUERY,a.WHO,a.IHIS_REPLY,a.APPLICABLE_SAP,a.APPLICABLE_EPOS,a.APPLICABLE_EPIC,
a.OBIEE, a.dlwb,a.APPLICABLE_TTSH,a.APPLICABLE_KTPH,a.APPLICABLE_IMH,a.APPLICABLE_WHC,a.APPLICABLE_NHGP,a.SPECIAL_NOTE,a.BUSINESS_LOGIC,a.MASTER_CODE_LIST,a.VOCABULARY,
a.BUSINESS_DESC,b.DOMAIN_DESC,b.SUB_DOMAIN_DESC,a.LINK_KEY,a.RELATIONSHIP_IND,a.ELEMENT_CD_STATUS,a.ELEMENT_CD_LINK,a.PAIRING,a.logical_linking,
a.REPOSITORY_SOURCE,a.REPOSITORY_TABLE,a.REPOSITORY_FIELD,a.TECHNICAL_DESC,a.TX_TYPE,a.LOAD_TYPE,a.LOAD_FREQUENCY,a.DATA_CURRENCY,a.DATA_TYPE,
a.CLASSIFICATION,a.RELEASED_VERSION,
a.CREATED_BY,to_char(a.CREATED_DATE,'dd/mm/yyyy') created_date,a.LAST_UPDATED_BY,to_char(a.LAST_UPDATE_DATE,'dd/mm/yyyy') LAST_UPDATE_DATE ,
to_char(a.INITIAL_LOAD_DATE,'dd/mm/yyyy') INITIAL_LOAD_DATE,to_char(sysdate,'dd/mm/yyyy') load_date,a.logical_Relationship,a.physical_Relationship,
a.source_schema,a.source_table,a.source_field,a.technical_logic,a.attribute_type,a.ref_link_context,
a.DATA_ELEMENT_SORT_KEY,b.DOMAIN_SORT_KEY,b.SUB_DOMAIN_SORT_KEY,a.ATTACHED,a.sub_domain_attached,a.source_ref,
a.CLASSIFICATION_EXCEPTION, a.CLASSIFICATION_EXCEPTION_ATTACHED
FROM saybeetan.rft_xls_Metadata_det_interim_vw a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
ORDER BY a.domain_cd,a.sub_domain_cd,TO_NUMBER(SUBSTR(a.element_cd,INSTR(a.element_cd,'_',1,2)+1,LENGTH(a.element_cd)-(INSTR(a.element_cd,'_',1,2)))),source_no; 


-- update rft_dai_domain_code for those without domain_desc
select a.domain_cd, a.domain_desc
from
(
    select domain_cd, domain_desc
    from saybeetan.rft_dai_domain_code  
    group by domain_cd, domain_desc
) a
inner join
(
    select domain_cd
    from saybeetan.rft_dai_domain_code  
    group by domain_cd
) b
    on a.domain_cd = b.domain_cd
order by a.domain_cd;

/*
update saybeetan.rft_dai_domain_code  
set domain_desc = 'Demographics and administrative information about a person independent of a specific health-related context.'
where domain_cd = 'A'
    and domain_desc is null;

commit;
*/

--          saybeetan.rft_dai_domain_code    
select *
from saybeetan.rft_dai_domain_code   
order by domain_sort_key, domain_cd, sub_domain_sort_key, seq_no, sub_domain_cd;
--order by row_sort;

         
--generate for IHiS--------------------------------------------------------------------------------------------------------------------
SELECT s_no,domain,sub_domain,table_name,column_name,element_cd,biz_element_name,OBIEE,business_logic,business_desc,pairing,technical_logic
FROM saybeetan.rft_xls_Metadata_det_operation
WHERE source_name='ONCDM'
AND domain ='Encounter'
ORDER BY s_no;

SELECT s_no,domain,sub_domain,table_name,column_name,element_cd,biz_element_name,OBIEE,business_logic,business_desc,pairing,technical_logic
FROM saybeetan.rft_xls_Metadata_det_person
WHERE source_name='ONCDM'
ORDER BY s_no;

SELECT s_no,domain,sub_domain,table_name,column_name,element_cd,biz_element_name,OBIEE,business_logic,business_desc,pairing,technical_logic
FROM saybeetan.rft_xls_Metadata_det_common
WHERE source_name='ONCDM'
ORDER BY s_no;

SELECT s_no,domain,sub_domain,table_name,column_name,element_cd,biz_element_name,OBIEE,business_logic,business_desc,pairing,technical_logic
FROM saybeetan.rft_xls_Metadata_det_financial
WHERE source_name='ONCDM'
ORDER BY s_no;

SELECT s_no,domain,sub_domain,table_name,column_name,element_cd,biz_element_name,OBIEE,business_logic,business_desc,pairing,technical_logic
FROM saybeetan.rft_xls_Metadata_det_condition
WHERE source_name='ONCDM'
ORDER BY s_no;

----------------------------------------------------------------------------------------------------------------------
--generate for Jillian
SELECT s_no,domain,sub_domain,element_cd,biz_element_name,OBIEE,business_logic,business_desc
FROM saybeetan.rft_xls_Metadata_det_operation
WHERE source_name='ONCDM'
AND domain ='Encounter'
AND OBIEE in (1,2,5)
ORDER BY s_no;

SELECT s_no,domain,sub_domain,element_cd,biz_element_name,OBIEE,business_logic,business_desc
FROM saybeetan.rft_xls_Metadata_det_person
WHERE source_name='ONCDM'
AND OBIEE in (1,2,5)
ORDER BY s_no;

SELECT s_no,domain,sub_domain,element_cd,biz_element_name,OBIEE,business_logic,business_desc
FROM saybeetan.rft_xls_Metadata_det_common
WHERE source_name='ONCDM'
AND OBIEE in (1,2,5)
ORDER BY s_no;

SELECT s_no,domain,sub_domain,element_cd,biz_element_name,OBIEE,business_logic,business_desc
FROM saybeetan.rft_xls_Metadata_det_financial
WHERE source_name='ONCDM'
AND OBIEE in (1,2,5)
ORDER BY s_no;

SELECT s_no,domain,sub_domain,element_cd,biz_element_name,OBIEE,business_logic,business_desc
FROM saybeetan.rft_xls_Metadata_det_condition
WHERE source_name='ONCDM'
AND OBIEE in (1,2,5) 
ORDER BY s_no;

------------------------------------------------------------------------------------------------------

grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det to wanlim;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det to meilinkoay;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det to kocng;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det to jsukardi;

grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_Person to wanlim;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_Person to meilinkoay;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_Person to kocng;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_Person to jsukardi;

grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_Common to wanlim;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_Common to meilinkoay;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_Common to kocng;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_Common to jsukardi;
 
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_Operation to wanlim;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_Operation to meilinkoay;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_Operation to kocng;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_Operation to jsukardi;

grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_financial to wanlim;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_financial to meilinkoay;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_financial to kocng;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_financial to jsukardi;
 
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_medication to wanlim;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_medication to meilinkoay;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_medication to kocng;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_medication to jsukardi;

grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_procedure to wanlim;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_procedure to meilinkoay;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_procedure to kocng;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_procedure to jsukardi;

grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_clinicalcharting to wanlim;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_clinicalcharting to meilinkoay;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_clinicalcharting to kocng;
grant select,insert,delete,update on saybeetan.rft_xls_Metadata_det_clinicalcharting to jsukardi;

grant select,insert,delete,update on saybeetan.RFT_XLS_DAI_COLUMN_SUMMARY to kocng;
grant select,insert,delete,update on saybeetan.RFT_XLS_DAI_srctable to kocng;
grant select,insert,delete,update on saybeetan.RFT_XLS_DAI_table_summary to kocng;
grant select,insert,delete,update on saybeetan.RFT_DAI_domain_code to kocng;
grant select,insert,delete,update on saybeetan.RFT_DAI_element_track to kocng;
grant select,insert,delete,update on saybeetan.RFT_dai_src_datamart to kocng;
-----------------------------------------------------------------------------------------
--Count of date elements in ONCDM

SELECT domain,sub_domain,count(*)
FROM saybeetan.RFT_XLS_METADATA_DET_PERSON
WHERE source_name ='ONCDM'
AND OBIEE in (1,2,5)
GROUP BY domain,sub_domain;

SELECT domain,sub_domain,count(*)
FROM saybeetan.RFT_XLS_METADATA_DET_COMMON
WHERE source_name ='ONCDM' 
AND OBIEE in (1,2,5)
GROUP BY domain,sub_domain;

SELECT domain,sub_domain,count(*)
FROM saybeetan.RFT_XLS_METADATA_DET_CONDITION
WHERE source_name ='ONCDM'
AND OBIEE in (1,2,5)
GROUP BY domain,sub_domain;

SELECT domain,sub_domain,count(*)
FROM saybeetan.RFT_XLS_METADATA_DET_FINANCIAL
WHERE source_name ='ONCDM'
AND OBIEE in (1,2,5)
GROUP BY domain,sub_domain;

SELECT domain,sub_domain,count(*)
FROM saybeetan.RFT_XLS_METADATA_DET_MEDICATION
WHERE source_name ='ONCDM'
AND OBIEE in (1,2,5)
GROUP BY domain,sub_domain;

SELECT domain,sub_domain,count(*)
FROM saybeetan.RFT_XLS_METADATA_DET_OPERATION
WHERE source_name ='ONCDM' 
AND OBIEE in (1,2,5)
GROUP BY domain,sub_domain;

SELECT domain,sub_domain,count(*)
FROM saybeetan.RFT_XLS_METADATA_DET_PROCEDURE
WHERE source_name ='ONCDM'
AND OBIEE in (1,2,5)
GROUP BY domain,sub_domain;
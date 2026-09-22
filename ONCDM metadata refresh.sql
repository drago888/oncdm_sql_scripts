-- check Say Bee metadata catalog
SELECT * FROM ALL_TABLES WHERE owner = 'SAYBEETAN' AND table_name like '%METADATA%';

SELECT * FROM ALL_TABLES WHERE owner = 'SAYBEETAN' AND table_name like '%DOMAIN%';

SELECT domain, sub_domain, domain_sort_key, sub_domain_sort_key FROM SAYBEETAN.RFT_DAI_DOMAIN_CODE ORDER BY domain_sort_key, sub_domain_sort_key ;

SELECT DISTINCT domain, sub_domain FROM SAYBEETAN.rft_xls_metadata_det_COMMON;

/*SELECT * FROM SAYBEETAN.rft_xls_metadata_det_COMMON where source_NAME = 'ONCDM' AND obiee IN (1, 2, 5);
SELECT * FROM SAYBEETAN.rft_xls_metadata_det_PERSON where source_NAME = 'ONCDM' and obiee in (1, 2, 5);*/

SELECT * FROM SAYBEETAN.rft_xls_metadata_det_COMMON where source_NAME = 'ONCDM' AND DLWB IN (1, 2, 3);
SELECT * FROM SAYBEETAN.rft_xls_metadata_det_PERSON where source_NAME = 'ONCDM' and DLWB in (1, 2, 3);

SELECT * FROM all_tables WHERE owner = 'SAYBEETAN' AND table_name LIKE 'RFT_XLS_METADATA_DET_MEDICATION%';

-- 11 records
SELECT owner, object_name, last_ddl_time, timestamp FROM all_objects WHERE object_name IN
(
'RFT_XLS_METADATA_DET',
'RFT_XLS_METADATA_DET_ARC',
'RFT_XLS_METADATA_DET_COMMON',
'RFT_XLS_METADATA_DET_CONDITION',
'RFT_XLS_METADATA_DET_FINANCIAL',
'RFT_XLS_METADATA_DET_MEDICATION',
'RFT_XLS_METADATA_DET_OPERATION',
'RFT_XLS_METADATA_DET_PERSON',
'RFT_XLS_METADATA_DET_PROCEDURE',
'RFT_XLS_METADATA_DET_CLINICALCHARTING',
'RFT_XLS_METADATA_DET_APPOINTMENT'
) AND (owner = 'SAYBEETAN'); 

-- OWNER	OBJECT_NAME	LAST_DDL_TIME	TIMESTAMP
-- SAYBEETAN	RFT_XLS_METADATA_DET_COMMON	07/05/2021	2021-05-07:12:01:17
-- SAYBEETAN	RFT_XLS_METADATA_DET_OPERATION	10/05/2021	2021-05-10:09:36:14
-- SAYBEETAN	RFT_XLS_METADATA_DET_PERSON	07/05/2021	2021-05-07:10:10:50

-- From Say Bee: metadata catalog
SELECT a.table_no, a.schema, a.domain, a.domain_status, a.table_name, b.column_name
FROM SAYBEETAN.rft_xls_dai_table_summary a INNER JOIN SAYBEETAN.rft_xls_dai_srctable b ON a.table_no = b.table_no
WHERE a.domain = 'Person'
AND a.domain_status IS NOT NULL
ORDER BY b.column_name;

--20231121 ---------------------------------------------------------------------------------------------------
SET DEFINE OFF;

-- added by NKL 20260729 to handle interim view
-- will get the domain from element_cd
create or replace function udf_get_domain_cd(p_element_cd varchar)
return varchar
is
    l_domain_cd varchar(500);
begin
    select SUBSTR(p_element_cd, 1, INSTR(p_element_cd, '_', 1, 1) - 1) into l_domain_cd from dual;

    return l_domain_cd;
end;
-- end of addition

create or replace function udf_gen_subdomain_cd(p_element_cd varchar, p_second_part_length int) 
return varchar
is
    l_element_cd varchar(100);
begin
   select SUBSTR(p_element_cd, 1, INSTR(p_element_cd, '_', 1, 1)) || 
          SUBSTR(LPAD(SUBSTR(p_element_cd, INSTR(p_element_cd, '_', 1, 1) + 1), p_second_part_length, '0'), p_second_part_length * - 1, p_second_part_length)
   into l_element_cd
   from dual;

   return l_element_cd;
end;
/

create or replace function        udf_gen_element_cd(p_element_cd varchar, p_second_part_length int, p_third_part_length int) 
return varchar
is
    l_element_cd varchar(100);
begin
   select SUBSTR(p_element_cd, 1, INSTR(p_element_cd, '_', 1, 1)) || 
          SUBSTR(LPAD(SUBSTR(p_element_cd, INSTR(p_element_cd, '_', 1, 1)+1,  INSTR(p_element_cd, '_', 1, 2)-(INSTR(p_element_cd, '_', 1, 1)+1)), p_second_part_length, '0'), p_second_part_length * - 1, p_second_part_length) ||
          '_' || SUBSTR(LPAD(SUBSTR(p_element_cd, INSTR(p_element_cd, '_', 1, 2) + 1), p_third_part_length, '0'), p_third_part_length * -1, p_third_part_length)
   into l_element_cd
   from dual;

   return l_element_cd;
end;
/

-- 20210312 ---------------------------------------------------------------------------------------------------

-- create a workshop image backup before refresh
--CREATE TABLE wanlim.rft_xls_metadata_det_workshop_25 AS SELECT * FROM wanlim.rft_xls_metadata_det;
--CREATE TABLE wanlim.rft_xls_metadata_det_workshop_XX AS SELECT * FROM wanlim.rft_xls_metadata_det;

-- copy SB final detail table to own schema
DROP TABLE wanlim.rft_xls_metadata_det PURGE;
CREATE TABLE wanlim.rft_xls_metadata_det AS SELECT sb.*, 0 as sort_key FROM saybeetan.rft_xls_metadata_det_operation sb WHERE 1 = 2;  -- create table structure

ALTER TABLE wanlim.rft_xls_metadata_det MODIFY source_ref VARCHAR2(500);

SELECT * FROM wanlim.rft_xls_metadata_det;-- WHERE source_name = 'ONCDM' AND biz_element_name LIKE 'WIP%';
SELECT * FROM saybeetan.rft_xls_metadata_det_common;

INSERT INTO wanlim.rft_xls_metadata_det SELECT sb.*, NULL as sort_key FROM saybeetan.rft_xls_metadata_det_common sb; -- populate SB Domain: Common
INSERT INTO wanlim.rft_xls_metadata_det SELECT sb.*, NULL as sort_key FROM saybeetan.rft_xls_metadata_det_condition sb; -- populate SB Domain: Condition
INSERT INTO wanlim.rft_xls_metadata_det SELECT sb.*, NULL as sort_key FROM saybeetan.rft_xls_metadata_det_financial sb; -- populate SB Domain: Financial
INSERT INTO wanlim.rft_xls_metadata_det SELECT sb.*, NULL as sort_key FROM saybeetan.rft_xls_metadata_det_medication sb; -- populate SB Domain: Medication (New)
INSERT INTO wanlim.rft_xls_metadata_det SELECT sb.*, NULL as sort_key FROM saybeetan.rft_xls_metadata_det_operation sb; -- populate SB Domain: Operation
INSERT INTO wanlim.rft_xls_metadata_det SELECT sb.*, NULL as sort_key FROM saybeetan.rft_xls_metadata_det_person sb; -- populate SB Domain: Person
INSERT INTO wanlim.rft_xls_metadata_det SELECT sb.*, NULL as sort_key FROM SAYBEETAN.rft_xls_metadata_det_procedure sb; -- populate SB Domain: Procdure (New)
INSERT INTO wanlim.rft_xls_metadata_det SELECT sb.*, NULL as sort_key FROM SAYBEETAN.rft_xls_metadata_det_clinicalcharting sb; -- populate SB Domain: flowsheet (New)
INSERT INTO wanlim.rft_xls_metadata_det SELECT sb.*, NULL as sort_key FROM SAYBEETAN.rft_xls_metadata_det_appointment sb; -- populate SB Domain: appointment (New)
INSERT INTO wanlim.rft_xls_metadata_det SELECT sb.*, NULL as sort_key FROM SAYBEETAN.rft_xls_metadata_det_interim_vw sb; -- populate SB Domain: Interim View (New)

COMMIT;

-- added by NKL
-- update b.domain, b.sub_domain, b.domain_desc, b.sub_domain_desc, b.domain_sort_key, b.sub_domain_sort_key
-- check for differences before update
-- 
-- Not required as already updated in row 876. Except for description which is not used in left menu
/*select count(1)
from
(
    select a.s_no, a.domain_cd, a.domain as excel_domain, b.domain, a.sub_domain as excel_sub_domain, b.sub_domain, 
           a.domain_desc as excel_domain_desc, b.domain_desc, a.sub_domain_desc as excel_sub_domain_desc, b.sub_domain_desc, 
           a.domain_sort_key as excel_domain_sort_key, b.domain_sort_key, a.sub_domain_sort_key as excel_sub_domain_sort_key, b.sub_domain_sort_key
    FROM wanlim.rft_xls_metadata_det a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
    where a.domain <> b.domain or a.sub_domain <> b.sub_domain or a.domain_desc <> b.domain_desc
        or a.sub_domain_desc <> b.sub_domain_desc or a.domain_sort_key <> b.domain_sort_key or a.sub_domain_sort_key <> b.sub_domain_sort_key
    order by a.s_no
);

select count(1)
from wanlim.rft_xls_metadata_det;

MERGE INTO wanlim.rft_xls_metadata_det a
USING (   
    select a.s_no, a.domain_cd, a.domain as excel_domain, b.domain, a.sub_domain as excel_sub_domain, b.sub_domain, 
           a.domain_desc as excel_domain_desc, b.domain_desc, a.sub_domain_desc as excel_sub_domain_desc, b.sub_domain_desc, 
           a.domain_sort_key as excel_domain_sort_key, b.domain_sort_key, a.sub_domain_sort_key as excel_sub_domain_sort_key, b.sub_domain_sort_key
    FROM wanlim.rft_xls_metadata_det a LEFT JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
    where a.domain <> b.domain or a.sub_domain <> b.sub_domain or a.domain_desc <> b.domain_desc
        or a.sub_domain_desc <> b.sub_domain_desc or a.domain_sort_key <> b.domain_sort_key or a.sub_domain_sort_key <> b.sub_domain_sort_key
    order by a.s_no 
) b
ON (a.s_no = b.s_no and a.domain_cd = b.domain_cd)
WHEN MATCHED THEN
    UPDATE SET a.domain = b.domain,
               a.sub_domain = b.sub_domain,
               a.domain_desc = b.domain_desc,
               a.sub_domain_desc = b.sub_domain_desc,
               a.domain_sort_key = b.domain_sort_key,
               a.sub_domain_sort_key = b.sub_domain_sort_key;*/
-- end of addtion

--commit;

-- check on SB table
SELECT DISTINCT domain_cd, domain
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND domain_cd IN (
SELECT domain_cd FROM (
SELECT DISTINCT domain_cd, domain FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM')
GROUP BY domain_cd, domain HAVING COUNT(*) > 1
);

/*
SELECT DISTINCT domain_cd, domain, sub_domain_cd, sub_domain 
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND sub_domain_cd IN (
SELECT sub_domain_cd FROM (
SELECT DISTINCT domain_cd, domain, sub_domain_cd, sub_domain FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM')
GROUP BY domain_cd, domain, sub_domain_cd HAVING COUNT(*) > 1
) ORDER BY 1, 2, 3,4 ;
*/

SELECT DISTINCT domain_cd, domain, sub_domain_cd, sub_domain 
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND sub_domain_cd IN (
SELECT sub_domain_cd FROM (
SELECT DISTINCT domain_cd, domain, sub_domain_cd, sub_domain FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' and dlwb in ('1','2','3'))
GROUP BY domain_cd, domain, sub_domain_cd HAVING COUNT(*) > 1
) ORDER BY 1, 2, 3,4 ;

SELECT element_cd, COUNT(*) FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' GROUP BY element_cd HAVING COUNT(*) > 1;

select *
FROM wanlim.rft_xls_metadata_det
where element_cd in ('A_1_72', 'A_1_75', 'A_1_77', 'A_1_76', 'A_1_74', 'A_1_73')
    and source_name = 'ONCDM'
order by element_cd;

SELECT 
S_NO, DOMAIN_CD, DOMAIN, SUB_DOMAIN_NO, SUB_DOMAIN_CD, SUB_DOMAIN, SOURCE_NAME, ELEMENT_CD, BIZ_ELEMENT_NAME, OBIEE, DLWB
FROM wanlim.rft_xls_metadata_det WHERE TRIM(element_cd) IN 
(SELECT TRIM(element_cd) FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' --AND obiee IN ('1', '2', '5') 
GROUP BY TRIM(element_cd) HAVING COUNT(*) > 1) AND source_name = 'ONCDM';

-- check same BIZ_ELEMENT_NAME having different ELEMENT_CD (duplicated) -- 20230327
/*
SELECT S_NO, DOMAIN_CD, DOMAIN, SUB_DOMAIN_NO, SUB_DOMAIN_CD, SUB_DOMAIN, SOURCE_NAME, ELEMENT_CD, BIZ_ELEMENT_NAME, OBIEE
FROM wanlim.rft_xls_metadata_det WHERE TRIM(biz_element_name) IN (SELECT TRIM(biz_element_name) FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND obiee IN ('1', '2', '5')
GROUP BY TRIM(biz_element_name) HAVING COUNT(*) > 1) AND source_name = 'ONCDM' ORDER BY BIZ_ELEMENT_NAME;*/

SELECT S_NO, DOMAIN_CD, DOMAIN, SUB_DOMAIN_NO, SUB_DOMAIN_CD, SUB_DOMAIN, SOURCE_NAME, ELEMENT_CD, BIZ_ELEMENT_NAME, OBIEE, DLWB
FROM wanlim.rft_xls_metadata_det WHERE TRIM(biz_element_name) IN (SELECT TRIM(biz_element_name) FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND dlwb IN ('1', '2', '3')
GROUP BY TRIM(biz_element_name) HAVING COUNT(*) > 1) AND source_name = 'ONCDM' ORDER BY BIZ_ELEMENT_NAME;

SELECT s_no, source_name, domain_cd, domain, sub_domain_cd, sub_domain, element_cd, biz_element_name FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND element_cd IN 
(SELECT element_cd FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' GROUP BY element_cd HAVING COUNT(*) > 1)
ordER BY  domain_cd, sub_domain_cd, element_cd;

-- check sort_key
/*
SELECT element_cd, NVL(data_element_sort_key, 999999), COUNT(*) FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND obiee IN ('1', '2', '5')
GROUP BY element_cd, NVL(data_element_sort_key, 999999) HAVING COUNT(*) > 1;
*/
SELECT element_cd, NVL(data_element_sort_key, 999999), COUNT(*) FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND DLWB IN ('1', '2', '3')
GROUP BY element_cd, NVL(data_element_sort_key, 999999) HAVING COUNT(*) > 1;

-- SELECT * FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND element_cd IN 
-- (SELECT element_cd FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' GROUP BY element_cd HAVING COUNT(*) > 1);

/*
SELECT domain_cd, domain, sub_domain_cd, sub_domain, COUNT(*) total,
SUM(CASE WHEN obiee IN ('1', '2') THEN 1 ELSE 0 END) active, SUM(CASE WHEN obiee IN ('5') THEN 1 ELSE 0 END) inactive
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND obiee IN ('1', '2', '5') GROUP BY domain_cd, domain, sub_domain_cd, sub_domain
ORDER BY domain_cd, sub_domain_cd;*/
SELECT domain_cd, domain, sub_domain_cd, sub_domain, COUNT(*) total,
SUM(CASE WHEN DLWB IN ('1', '2') THEN 1 ELSE 0 END) active, SUM(CASE WHEN dlwb IN (' ') THEN 1 ELSE 0 END) inactive
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND DLWB IN ('1', '2') GROUP BY domain_cd, domain, sub_domain_cd, sub_domain
ORDER BY domain_cd, sub_domain_cd;

-- check any biz element name not following abbreviations (updated as at workshop 22)
SET SCAN OFF DEFINE OFF;
/*
SELECT domain_cd, domain, sub_domain_cd, sub_domain, element_cd, biz_element_name, source_name
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND obiee IN ('1', '2', '5') --AND domain_cd <> 'D'
AND (
UPPER(biz_element_name) LIKE '%ADMINISTER%' OR
UPPER(biz_element_name) LIKE '%ADMINISTRATION%' OR
UPPER(biz_element_name) LIKE '%ADMINISTRATIVE%' OR
UPPER(biz_element_name) LIKE '%ADMISSION%' OR
UPPER(biz_element_name) LIKE '%ADMISSION%TRANSFER%DISCHARGE%' OR
UPPER(biz_element_name) LIKE '%AMOUNT%' OR
UPPER(biz_element_name) LIKE '%ANATOMICAL%THERAPEUTIC%CHEMICAL%' OR
UPPER(biz_element_name) LIKE '%APPOINTMENT%' OR
UPPER(biz_element_name) LIKE '%CALCULATED%' OR
UPPER(biz_element_name) LIKE '%CATEGORY%' OR
UPPER(biz_element_name) LIKE '%COMMUNITY%HOSPITAL%' OR
UPPER(biz_element_name) LIKE '%DATE%OF%BIRTH%' OR
UPPER(biz_element_name) LIKE '%DAY%SURGERY%' OR
UPPER(biz_element_name) LIKE '%DEPARTMENT%' OR
UPPER(biz_element_name) LIKE '%DESCRIPTION%' OR
UPPER(biz_element_name) LIKE '%DIAGNOSIS%' OR
UPPER(biz_element_name) LIKE '%DISCHARGE%' OR
UPPER(biz_element_name) LIKE '%DISCONTINUED%' OR
UPPER(biz_element_name) LIKE '%DOCUMENT%' OR
UPPER(biz_element_name) LIKE '%EMERGENCY%' OR
UPPER(biz_element_name) LIKE '%GENERATION%PACKAGE%' OR
UPPER(biz_element_name) LIKE '%GOVERNMENT%' OR
UPPER(biz_element_name) LIKE '%GROUP%' OR
UPPER(biz_element_name) LIKE '%IDENTIFICATION%' OR
UPPER(biz_element_name) LIKE '%INDICATOR%' OR
UPPER(biz_element_name) LIKE '%INPATIENT%' OR
UPPER(biz_element_name) LIKE '%INTENSIVE%CARE%UNIT%' OR
UPPER(biz_element_name) LIKE '%LENGTH%OF%STAY%' OR
UPPER(biz_element_name) LIKE '%MAXIMUM%' OR
UPPER(biz_element_name) LIKE '%MEAN%TEST%' OR
UPPER(biz_element_name) LIKE '%MEAN%TEST%OUTPATIENT%' OR
UPPER(biz_element_name) LIKE '%MEDICATION%' OR
UPPER(biz_element_name) LIKE '%MERDEKA%GENERATION%' OR
UPPER(biz_element_name) LIKE '%MINIMUM%' OR
UPPER(biz_element_name) LIKE '%NATIONAL%DRUG%CODE%' OR
UPPER(biz_element_name) LIKE '%NEXT%OF%KIN%' OR
UPPER(biz_element_name) LIKE '%NUMBER%' OR
UPPER(biz_element_name) LIKE '%NURSING%' OR
UPPER(biz_element_name) LIKE '%ORGANIZATION%UNIT%' OR
UPPER(biz_element_name) LIKE '%OUTPATIENT%' OR
UPPER(biz_element_name) LIKE '%PENDING%' OR
UPPER(biz_element_name) LIKE '%PERFORMING%' OR
UPPER(biz_element_name) LIKE '%PIONEER%GENERATION%' OR
UPPER(biz_element_name) LIKE '%PRESCRIPTION%' OR
UPPER(biz_element_name) LIKE '%PROCEDURE%' OR
UPPER(biz_element_name) LIKE '%QUANTITY%' OR
UPPER(biz_element_name) LIKE '%REFERENCE%' OR
UPPER(biz_element_name) LIKE '%REQUESTING%' OR
UPPER(biz_element_name) LIKE '%SCHEDULED%' OR
UPPER(biz_element_name) LIKE '%SEQUENCE%' OR
UPPER(biz_element_name) LIKE '%SINGAPORE%DRUG%DICTIONARY%' OR
UPPER(biz_element_name) LIKE '%TRANSACTION%' OR
UPPER(biz_element_name) LIKE '%TREATMENT%' OR
UPPER(biz_element_name) LIKE '%UNIT%OF%MEASURE%' OR
UPPER(biz_element_name) LIKE '%UNSCHEDULED%' OR
UPPER(biz_element_name) LIKE '%A&E%' OR
UPPER(biz_element_name) LIKE '%NO.%' OR
UPPER(biz_element_name) LIKE '%CALCULATED%' OR
UPPER(biz_element_name) LIKE '%EMERGENCY%' OR
UPPER(biz_element_name) LIKE '%COMMUNITY HOSPITAL%' OR
UPPER(biz_element_name) LIKE '%AVERAGELENGTH of STAY%' OR
UPPER(biz_element_name) LIKE '%CONTACT SERIAL NUMBER%' OR
UPPER(biz_element_name) LIKE '%MINUTE%' OR
UPPER(biz_element_name) LIKE '%MINUTES%' OR
UPPER(biz_element_name) LIKE '%REQUEST%' OR
UPPER(biz_element_name) LIKE '%REQUESTED%' OR
UPPER(biz_element_name) LIKE '%MASS CASUALTY INCIDENT%' OR
UPPER(biz_element_name) LIKE '%REASON for ENCOUNTER%' OR
UPPER(biz_element_name) LIKE '%INPATIENT DEFINITIVE CARE%' OR
UPPER(biz_element_name) LIKE '%NON-FORMULARY%' OR
UPPER(biz_element_name) LIKE '%INTER FACILITY TRANSFER%' OR
UPPER(biz_element_name) LIKE '%HOUR%' OR
UPPER(biz_element_name) LIKE '%HOURS%' OR
UPPER(biz_element_name) LIKE '%PREVIOUS%' OR
UPPER(biz_element_name) LIKE '%CURRENT%' OR
UPPER(biz_element_name) LIKE '%INSTITUTION%' OR
UPPER(biz_element_name) LIKE '%\%'
) ORDER BY sort_key;*/

SELECT domain_cd, domain, sub_domain_cd, sub_domain, element_cd, biz_element_name, source_name
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND dlwb IN ('1', '2') --AND domain_cd <> 'D'
AND (
UPPER(biz_element_name) LIKE upper('%Abbreviation%') OR
UPPER(biz_element_name) LIKE upper('%Accounts%Receivable%') OR
UPPER(biz_element_name) LIKE upper('%ADMINISTER%') OR
UPPER(biz_element_name) LIKE upper('%ADMINISTRATION%') OR
UPPER(biz_element_name) LIKE upper('%ADMINISTRATIVE%') OR
UPPER(biz_element_name) LIKE upper('%ADMISSION%') OR
UPPER(biz_element_name) LIKE upper('%ADMISSION%TRANSFER%DISCHARGE%') OR
UPPER(biz_element_name) LIKE upper('%Advanced%Practioner%Nurse%') OR
UPPER(biz_element_name) LIKE upper('%AMOUNT%') OR
UPPER(biz_element_name) LIKE upper('%ANATOMICAL%THERAPEUTIC%CHEMICAL%') OR
UPPER(biz_element_name) LIKE upper('%APPOINTMENT%') OR
UPPER(biz_element_name) LIKE upper('%Average%Length%of%Stay%') OR
UPPER(biz_element_name) LIKE upper('%Blood%Pressure%') OR
UPPER(biz_element_name) LIKE upper('%Body%Mass%Index%') OR
UPPER(biz_element_name) LIKE upper('%CALCULATED%') OR
UPPER(biz_element_name) LIKE upper('%CATEGORY%') OR
UPPER(biz_element_name) LIKE upper('%Community%Health%Assist%Scheme%') OR
UPPER(biz_element_name) LIKE upper('%COMMUNITY%HOSPITAL%') OR
UPPER(biz_element_name) LIKE upper('%Contact%Serial%Number%') OR
UPPER(biz_element_name) LIKE upper('%Current%') OR
UPPER(biz_element_name) LIKE upper('%DATE%OF%BIRTH%') OR
UPPER(biz_element_name) LIKE upper('%DAY%SURGERY%') OR
UPPER(biz_element_name) LIKE upper('%DEPARTMENT%') OR
UPPER(biz_element_name) LIKE upper('%DESCRIPTION%') OR
UPPER(biz_element_name) LIKE upper('%DIAGNOSIS%') OR
UPPER(biz_element_name) LIKE upper('%DISCHARGE%') OR
UPPER(biz_element_name) LIKE upper('%DISCONTINUED%') OR
UPPER(biz_element_name) LIKE upper('%DOCUMENT%') OR
UPPER(biz_element_name) LIKE upper('%Emergency%Department%') OR
UPPER(biz_element_name) LIKE upper('%Family%Physician%') OR
UPPER(biz_element_name) LIKE upper('%Financial%Assistance%') OR
UPPER(biz_element_name) LIKE upper('%GENERATION%PACKAGE%') OR
UPPER(biz_element_name) LIKE upper('%GOVERNMENT%') OR
UPPER(biz_element_name) LIKE upper('%GROUP%') OR
UPPER(biz_element_name) LIKE upper('%Health%Maintenance%') OR
UPPER(biz_element_name) LIKE upper('%Healthcare%Institution%') OR
UPPER(biz_element_name) LIKE upper('%Healthier%SG%') OR
UPPER(biz_element_name) LIKE upper('%History%') OR
UPPER(biz_element_name) LIKE upper('%IDENTIFICATION%') OR
UPPER(biz_element_name) LIKE upper('%INDICATOR%') OR
UPPER(biz_element_name) LIKE upper('%INPATIENT%') OR
UPPER(biz_element_name) LIKE upper('%Inpatient%Definitive%Care%') OR
UPPER(biz_element_name) LIKE upper('%Institution%') OR
UPPER(biz_element_name) LIKE upper('%INTENSIVE%CARE%UNIT%') OR
UPPER(biz_element_name) LIKE upper('%Intensive%Care%Unit%') OR
UPPER(biz_element_name) LIKE upper('%Inter%Facility%Transfer%') OR
UPPER(biz_element_name) LIKE upper('%LENGTH%OF%STAY%') OR
UPPER(biz_element_name) LIKE upper('%Mass%Casualty%Incident%') OR
UPPER(biz_element_name) LIKE upper('%MAXIMUM%') OR
UPPER(biz_element_name) LIKE upper('%MEAN%TEST%') OR
UPPER(biz_element_name) LIKE upper('%MEAN%TEST%OUTPATIENT%') OR
UPPER(biz_element_name) LIKE upper('%MEDICATION%') OR
UPPER(biz_element_name) LIKE upper('%Medication%Assistance%Fund%') OR
UPPER(biz_element_name) LIKE upper('%MERDEKA%GENERATION%') OR
UPPER(biz_element_name) LIKE upper('%MINIMUM%') OR
UPPER(biz_element_name) LIKE upper('%Minute%') OR
UPPER(biz_element_name) LIKE upper('%NATIONAL%DRUG%CODE%') OR
UPPER(biz_element_name) LIKE upper('%National%Electronic%Medical%Social%Work%') OR
UPPER(biz_element_name) LIKE upper('%NEXT%OF%KIN%') OR
UPPER(biz_element_name) LIKE upper('%Non%Formulary%') OR
UPPER(biz_element_name) LIKE upper('%NUMBER%') OR
UPPER(biz_element_name) LIKE upper('%NURSING%') OR
UPPER(biz_element_name) LIKE upper('%ORGANIZATION%UNIT%') OR
UPPER(biz_element_name) LIKE upper('%OUTPATIENT%') OR
UPPER(biz_element_name) LIKE upper('%Oxygen%saturation%') OR
UPPER(biz_element_name) LIKE upper('%PENDING%') OR
UPPER(biz_element_name) LIKE upper('%percent%') OR
UPPER(biz_element_name) LIKE upper('%PERFORMING%') OR
UPPER(biz_element_name) LIKE upper('%Permanent%Resident%') OR
UPPER(biz_element_name) LIKE upper('%PIONEER%GENERATION%') OR
UPPER(biz_element_name) LIKE upper('%PRESCRIPTION%') OR
UPPER(biz_element_name) LIKE upper('%Previous%') OR
UPPER(biz_element_name) LIKE upper('%Primary%Care%Provider%') OR
UPPER(biz_element_name) LIKE upper('%PROCEDURE%') OR
UPPER(biz_element_name) LIKE upper('%QUANTITY%') OR
UPPER(biz_element_name) LIKE upper('%Reason%For%Encounter%') OR
UPPER(biz_element_name) LIKE upper('%REFERENCE%') OR
UPPER(biz_element_name) LIKE upper('%REQUEST%') OR
UPPER(biz_element_name) LIKE upper('%Rescheduled%') OR
UPPER(biz_element_name) LIKE upper('%SCHEDULED%') OR
UPPER(biz_element_name) LIKE upper('%Scheduling%') OR
UPPER(biz_element_name) LIKE upper('%Screen%For%Life%') OR
UPPER(biz_element_name) LIKE upper('%seconds%') OR
UPPER(biz_element_name) LIKE upper('%SEQUENCE%') OR
UPPER(biz_element_name) LIKE upper('%Singapore%Citizen%') OR
UPPER(biz_element_name) LIKE upper('%SINGAPORE%DRUG%DICTIONARY%') OR
UPPER(biz_element_name) LIKE upper('%Specialist%Outpatient%Clinic%') OR
UPPER(biz_element_name) LIKE upper('%TRANSACTION%') OR
UPPER(biz_element_name) LIKE upper('%TREATMENT%') OR
UPPER(biz_element_name) LIKE upper('%UNIT%OF%MEASURE%') OR
UPPER(biz_element_name) LIKE upper('%Universally%Unique%Identifier%') OR
UPPER(biz_element_name) LIKE upper('%UNSCHEDULED%') OR
UPPER(biz_element_name) LIKE upper('%Vaccine%Information%Statement%') OR
UPPER(biz_element_name) LIKE upper('%without%') 
/*
UPPER(biz_element_name) LIKE '%A&E%' OR
UPPER(biz_element_name) LIKE '%NO.%' OR
UPPER(biz_element_name) LIKE '%CALCULATED%' OR
UPPER(biz_element_name) LIKE '%EMERGENCY%' OR
UPPER(biz_element_name) LIKE '%COMMUNITY HOSPITAL%' OR
UPPER(biz_element_name) LIKE '%AVERAGELENGTH of STAY%' OR
UPPER(biz_element_name) LIKE '%CONTACT SERIAL NUMBER%' OR
UPPER(biz_element_name) LIKE '%MINUTE%' OR
UPPER(biz_element_name) LIKE '%MINUTES%' OR
UPPER(biz_element_name) LIKE '%REQUEST%' OR
UPPER(biz_element_name) LIKE '%REQUESTED%' OR
UPPER(biz_element_name) LIKE '%MASS CASUALTY INCIDENT%' OR
UPPER(biz_element_name) LIKE '%REASON for ENCOUNTER%' OR
UPPER(biz_element_name) LIKE '%INPATIENT DEFINITIVE CARE%' OR
UPPER(biz_element_name) LIKE '%NON-FORMULARY%' OR
UPPER(biz_element_name) LIKE '%INTER FACILITY TRANSFER%' OR
UPPER(biz_element_name) LIKE '%HOUR%' OR
UPPER(biz_element_name) LIKE '%HOURS%' OR
UPPER(biz_element_name) LIKE '%PREVIOUS%' OR
UPPER(biz_element_name) LIKE '%CURRENT%' OR
UPPER(biz_element_name) LIKE '%INSTITUTION%' OR
UPPER(biz_element_name) LIKE '%\%'
*/
) ORDER BY sort_key;

-- check business definition & logic
/*
SELECT obiee, domain_cd, domain, sub_domain_cd, sub_domain, element_cd, biz_element_name, source_name, business_desc
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND obiee IN ('1', '2', '5') --AND domain_cd <> 'D'
AND business_desc IN (
SELECT business_desc FROM (
SELECT DISTINCT element_cd, business_desc
--FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND obiee IN ('1', '2') AND domain_cd <> 'D' AND business_desc IS NOT NULL)
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND obiee IN ('1', '2', '5') AND business_desc IS NOT NULL)
GROUP BY business_desc HAVING COUNT(*) > 1) ORDER BY business_desc, domain, sub_domain, sort_key;*/

SELECT obiee, dlwb, domain_cd, domain, sub_domain_cd, sub_domain, element_cd, biz_element_name, source_name, business_desc
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND dlwb IN ('1', '2') --AND domain_cd <> 'D'
AND business_desc IN (
SELECT business_desc FROM (
SELECT DISTINCT element_cd, business_desc
--FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND obiee IN ('1', '2') AND domain_cd <> 'D' AND business_desc IS NOT NULL)
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND dlwb IN ('1', '2') AND business_desc IS NOT NULL)
GROUP BY business_desc HAVING COUNT(*) > 1) ORDER BY business_desc, domain, sub_domain, sort_key;

-- check business logic
/*
SELECT obiee, domain_cd, domain, sub_domain_cd, sub_domain, element_cd, biz_element_name, source_name, business_logic
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND obiee IN ('1', '2', '5') --AND domain_cd <> 'D'
AND business_logic <> '-' AND business_logic <> 'WIP' AND business_logic IN (
SELECT business_logic FROM (
SELECT DISTINCT element_cd, business_logic
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND obiee IN ('1', '2', '5') AND business_desc IS NOT NULL)
GROUP BY business_logic HAVING COUNT(*) > 1) ORDER BY business_logic, domain, sub_domain, sort_key;*/

SELECT obiee, dlwb, domain_cd, domain, sub_domain_cd, sub_domain, element_cd, biz_element_name, source_name, business_logic
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND dlwb IN ('1', '2') --AND domain_cd <> 'D'
AND business_logic <> '-' AND business_logic <> 'WIP' AND business_logic IN (
SELECT business_logic FROM (
SELECT DISTINCT element_cd, business_logic
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND dlwb IN ('1', '2') AND business_desc IS NOT NULL)
GROUP BY business_logic HAVING COUNT(*) > 1) ORDER BY business_logic, domain, sub_domain, sort_key;

-- patch domain_sort_key if NULL value found
SELECT * FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM') AND domain_sort_key IS NULL;
 
UPDATE wanlim.rft_xls_metadata_det a
 SET domain_sort_key = (SELECT MIN(domain_sort_key) FROM saybeetan.rft_dai_domain_code sb WHERE sb.domain_cd = a.domain_cd)
 WHERE source_name IN ('ONCDM') AND domain_sort_key IS NULL;
 
-- patch sub domain_sort_key if NULL value found
SELECT * FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM') AND sub_domain_sort_key IS NULL;
 
UPDATE wanlim.rft_xls_metadata_det a
 SET sub_domain_sort_key = (SELECT MIN(sub_domain_sort_key) FROM saybeetan.rft_dai_domain_code sb WHERE sb.sub_domain_cd = a.sub_domain_cd)
 WHERE source_name IN ('ONCDM') AND sub_domain_sort_key IS NULL;
 
 -- check domain_sort_key
SELECT DISTINCT domain_cd, domain, domain_sort_key
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND domain_cd IN (
SELECT domain_cd FROM (
SELECT DISTINCT domain_cd, domain, domain_sort_key FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM')
GROUP BY domain_cd, domain_sort_key HAVING COUNT(*) > 1
);

 -- check sub_domain_sort_key
SELECT DISTINCT domain_cd, domain, sub_domain_cd, sub_domain, domain_sort_key, sub_domain_sort_key
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND sub_domain_cd IN (
SELECT sub_domain_cd FROM (
SELECT DISTINCT sub_domain_cd, sub_domain, sub_domain_sort_key FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM')
GROUP BY sub_domain_cd, sub_domain_sort_key HAVING COUNT(*) > 1
) ORDER BY domain_sort_key, sub_domain_sort_key;

UPDATE wanlim.rft_xls_metadata_det SET sub_domain_sort_key = 9999 WHERE source_name IN ('ONCDM') AND sub_domain_sort_key IS NULL;

COMMIT;


-- step 1: default SORT_KEY to ELEMENT_CD
/*
SELECT DOMAIN_CD, DOMAIN, SUB_DOMAIN_CD, SUB_DOMAIN, ELEMENT_CD, BIZ_ELEMENT_NAME, SOURCE_NAME, obiee, data_element_sort_key
 FROM  wanlim.rft_xls_metadata_det WHERE data_element_sort_key IS NULL AND source_name = 'ONCDM' AND OBIEE IN (1, 2, 5) ORDER BY element_cd;
SELECT * FROM  saybeetan.rft_xls_metadata_det_operation WHERE data_element_sort_key IS NULL AND source_name = 'ONCDM' AND OBIEE IN (1, 2, 5);*/

SELECT DOMAIN_CD, DOMAIN, SUB_DOMAIN_CD, SUB_DOMAIN, ELEMENT_CD, BIZ_ELEMENT_NAME, SOURCE_NAME, obiee, dlwb, data_element_sort_key
 FROM  wanlim.rft_xls_metadata_det WHERE data_element_sort_key IS NULL AND source_name = 'ONCDM' AND dlwb IN ('1', '2') ORDER BY element_cd;
SELECT * FROM  saybeetan.rft_xls_metadata_det_operation WHERE data_element_sort_key IS NULL AND source_name = 'ONCDM' AND dlwb IN ('1', '2');

UPDATE wanlim.rft_xls_metadata_det SET sort_key = data_element_sort_key;

/*
UPDATE wanlim.rft_xls_metadata_det SET sort_key = TO_NUMBER(SUBSTR(element_cd, INSTR(element_cd, '_', 1, 2)+1)) WHERE source_name = 'ONCDM' AND OBIEE IN (1, 2, 5) AND sort_key IS NULL;  -- default to element_cd as sort 
COMMIT;*/

UPDATE wanlim.rft_xls_metadata_det SET sort_key = TO_NUMBER(SUBSTR(element_cd, INSTR(element_cd, '_', 1, 2)+1)) WHERE source_name = 'ONCDM' AND dlwb IN ('1','2', '3') AND sort_key IS NULL;  -- default to element_cd as sort 
COMMIT;

-- step 2: default SORT_KEY to min ELEMENT_CD value within pairing set
-- removed by NKL 20260128 as pairing no longer required
/*SELECT a.pairing, a.sort_key, a.* FROM wanlim.rft_xls_metadata_det a WHERE pairing IS NOT NULL AND pairing <> '-' ORDER BY a.pairing;

UPDATE wanlim.rft_xls_metadata_det a
SET sort_key = (
SELECT MIN(sort_key) min_pairing FROM wanlim.rft_xls_metadata_det b 
WHERE b.pairing = a.pairing AND b.pairing IS NOT NULL AND b.pairing <> '-' --AND domain_cd <> 'D'
GROUP BY b.pairing
) WHERE a.pairing IS NOT NULL AND a.pairing <> '-';

SELECT a.*, b.min_pairing FROM wanlim.rft_xls_metadata_det a
LEFT JOIN 
(SELECT pairing, MIN(sort_key) min_pairing FROM wanlim.rft_xls_metadata_det WHERE pairing IS NOT NULL AND pairing <> '-' GROUP BY pairing) b
on a.pairing = b.pairing
WHERE a.pairing IS NOT NULL AND a.pairing <> '-' ;

COMMIT;
*/
-- end of removal



-- kocng script  ----------------------------------------------------------------------------------------------------

--drop table wanlim.rft_xls_poc_domain_table;
--purge table wanlim.rft_xls_poc_domain_table;

/*
create table wanlim.rft_xls_poc_domain_table as
select *
from 
(
select trim(domain_cd) as domain_id, 
       trim(domain) as domain_name, 
       trim(domain) as text, 
       'domain' as type,
       'domain' as data_type, /*business_desc as business_description,*/
/*       domain_desc as business_description, 
       trim(classification) as classification,
       trim(created_by) as created_by, 
       to_char(created_date,'DD-Mon-YYYY') as created_date, 
       trim(last_updated_by) as updated_by, 
       to_char(last_update_date,'DD-Mon-YYYY') as update_date,
       domain_sort_key,
       row_number() over ( partition by domain_cd
                         order by case 
                                  when trim(domain_desc) = '-' then 'zzzzzzzzzzzzzz'
                                  else domain_desc
                                  end, created_by) as rnum 
       --domain_desc, sub_domain_desc 
from wanlim.rft_xls_metadata_det
where trim(source_name) in ('ONCDM')
  -- and created_by is not null
  AND obiee IN ('1', '2', '5') -- V25: tentatively exclude obiee = 3 which is for logical data model
  --AND domain_cd <> 'D'
group by domain_cd, domain, classification,
       created_by, created_date, last_updated_by, last_update_date, domain_desc, domain_sort_key 
        /*business_desc, domain_desc, sub_domain_desc */ 
/*order by domain_cd
)
where rnum = 1;*/

drop table wanlim.rft_xls_poc_domain_table purge;

create table wanlim.rft_xls_poc_domain_table as
select *
from 
(
select trim(domain_cd) as domain_id, 
       trim(domain) as domain_name, 
       trim(domain) as text, 
       'domain' as type,
       'domain' as data_type, /*business_desc as business_description,*/
       domain_desc as business_description, 
       trim(classification) as classification,
       trim(created_by) as created_by, 
       to_char(created_date,'DD-Mon-YYYY') as created_date, 
       trim(last_updated_by) as updated_by, 
       to_char(last_update_date,'DD-Mon-YYYY') as update_date,
       domain_sort_key,
       row_number() over ( partition by domain_cd
                         order by case 
                                  when trim(domain_desc) = '-' then 'zzzzzzzzzzzzzz'
                                  else domain_desc
                                  end, created_by) as rnum 
       --domain_desc, sub_domain_desc 
from wanlim.rft_xls_metadata_det
where trim(source_name) in ('ONCDM')
  -- and created_by is not null
  --AND obiee IN ('1', '2', '5') -- V25: tentatively exclude obiee = 3 which is for logical data model
  AND dlwb IN ('1', '2','3')
  --AND domain_cd <> 'D'
group by domain_cd, domain, classification,
       created_by, created_date, last_updated_by, last_update_date, domain_desc, domain_sort_key 
        /*business_desc, domain_desc, sub_domain_desc */ 
order by domain_cd
)
where rnum = 1;

select *
from wanlim.rft_xls_poc_domain_table ORDER BY domain_sort_key;


drop table wanlim.rft_xls_poc_sub_domain_table;
purge table wanlim.rft_xls_poc_sub_domain_table;

-- key in quot when prompt for quot:
/*
create table wanlim.rft_xls_poc_sub_domain_table as
select *
from 
(
select trim(sub_domain_cd) as sub_domain_id, 
       trim(sub_domain) as sub_domain_name, 
       '<a href=''javascript:void(0);'' onclick=''activateNode(' || chr(38) || 'quot;' || trim(sub_domain_cd) || 
       chr(38) || 'quot;)''>' || trim(sub_domain) || '</a>' as sub_domain_name_link,
       trim(sub_domain) as text, 
       'sub_domain' as type, 
       'sub_domain' as data_type, 
       trim(domain_cd) as parent_id, 
       trim(load_frequency) as load_frequency, 
       trim(sub_domain_desc) as business_description, 
       trim(classification) as classification, 
       trim(created_by) as created_by, 
       to_char(created_date,'DD-Mon-YYYY') as created_date, 
       trim(last_updated_by) as updated_by,
       '<a href=''javascript(void(0);'' onclick=''activateNode(' || chr(38) || 'quot;' || trim(sub_domain_cd) || chr(38) || 
       'quot;)''>' || trim(sub_domain) || '</a>' as data_element_name_link,
       to_char(last_update_date, 'DD-Mon-YYYY') as updated_date, 
       trim(data_type) as data_element_type, sub_domain_sort_key,
       row_number() over (partition by domain_cd, sub_domain_cd
                          order by case sub_domain_desc
                                   when '-' then 'zzzzzzzzzzzzzzz'
                                   else sub_domain_desc
                                   end,
                                   case load_frequency
                                   when '-' then 'zzzzzzzzzzzzzzz'
                                   else load_frequency
                                   end, created_by) as rnum
from wanlim.rft_xls_metadata_det
where trim(source_name) in ('ONCDM')
AND obiee IN ('1', '2', '5') -- V25: tentatively exclude obiee = 3 which is for logical data model
--AND domain_cd <> 'D'
group by sub_domain_cd, sub_domain, 
       sub_domain, domain_cd, load_frequency, data_type, 
       sub_domain_desc, classification, created_by, created_date, last_updated_by,
       last_update_date, sub_domain_sort_key
order by domain_cd, sub_domain_cd
)
where rnum = 1;
*/

create table wanlim.rft_xls_poc_sub_domain_table as
select *
from 
(
select trim(sub_domain_cd) as sub_domain_id, 
       trim(sub_domain) as sub_domain_name, 
       '<a href=''javascript:void(0);'' onclick=''activateNode(' || chr(38) || 'quot;' || trim(sub_domain_cd) || 
       chr(38) || 'quot;)''>' || trim(sub_domain) || '</a>' as sub_domain_name_link,
       trim(sub_domain) as text, 
       'sub_domain' as type, 
       'sub_domain' as data_type, 
       trim(domain_cd) as parent_id, 
       trim(load_frequency) as load_frequency, 
       trim(sub_domain_desc) as business_description, 
       trim(classification) as classification, 
       trim(created_by) as created_by, 
       to_char(created_date,'DD-Mon-YYYY') as created_date, 
       trim(last_updated_by) as updated_by,
       '<a href=''javascript(void(0);'' onclick=''activateNode(' || chr(38) || 'quot;' || trim(sub_domain_cd) || chr(38) || 
       'quot;)''>' || trim(sub_domain) || '</a>' as data_element_name_link,
       to_char(last_update_date, 'DD-Mon-YYYY') as updated_date, 
       trim(data_type) as data_element_type, sub_domain_sort_key,
       row_number() over (partition by domain_cd, sub_domain_cd
                          order by case sub_domain_desc
                                   when '-' then 'zzzzzzzzzzzzzzz'
                                   else sub_domain_desc
                                   end,
                                   case load_frequency
                                   when '-' then 'zzzzzzzzzzzzzzz'
                                   else load_frequency
                                   end, created_by) as rnum
from wanlim.rft_xls_metadata_det
where trim(source_name) in ('ONCDM')
AND dlwb IN ('1', '2', '3') 
--AND domain_cd <> 'D'
group by sub_domain_cd, sub_domain, 
       sub_domain, domain_cd, load_frequency, data_type, 
       sub_domain_desc, classification, created_by, created_date, last_updated_by,
       last_update_date, sub_domain_sort_key
order by domain_cd, sub_domain_cd
)
where rnum = 1;

select *
from wanlim.rft_xls_poc_sub_domain_table;

drop table wanlim.rft_xls_poc_element_table;
purge table wanlim.rft_xls_poc_element_table;

/*
create table wanlim.rft_xls_poc_element_table as
select trim(element_cd) as data_element_id, 
       case 
       when biz_element_name is not null then trim(biz_element_name)
       else 'No Element Name decided yet' 
       end as name,
       '<a href=''javascript:void(0);'' onclick=''activateNode(' || chr(38) || 'quot;' || trim(element_cd) || chr(38)
       || 'quot;)''>' || case 
                         when biz_element_name is not null then trim(biz_element_name)
                         else 'No Element Name decided yet' 
                         end || '</a>' as data_element_name,
       case 
       when biz_element_name is not null then trim(biz_element_name)
       else 'No Element Name decided yet' 
       end as text,
       'data_element' as type, 
       /*case 
       when data_type is not null and data_type <> '-' then trim(data_type)
       when column_name like '%KEY' then 'Number'
       when column_name like '%DATE' then 'Date'
       when column_name like '%TIME' then 'Time'
       else 'Text' 
       end as data_type,*/
 /*      trim(data_type) as data_type,
       trim(sub_domain_cd) as parent_id,
       trim(domain_cd) as grandparent_id,
       case
       when business_desc is not null then trim(business_desc)
       else trim(sub_domain_desc)
       end as business_description,
       trim(business_logic) as business_logic,
       case lower(trim(element_cd_status))
       when 'deprecated' then 'Yes'
       else 'No'
       end as deprecated,
       trim(link_key) as active_element_key,
       trim(element_cd_link) as active_element_link,
       trim(special_note) as special_note,
       case trim(obiee)
       when '1' then 1
       else 0
       end as applicable_obiee,
       case trim(applicable_ttsh)
       when '1' then 1
       else 0
       end as applicable_ttsh,
       case trim(applicable_ktph)
       when '1' then 1
       else 0
       end as applicable_ktph,
       case trim(applicable_imh)
       when '1' then 1
       else 0
       end as applicable_imh,
       case trim(applicable_whc)
       when '1' then 1
       else 0
       end as applicable_whc,
       case trim(applicable_nhgp)
       when '1' then 1
       else 0
       end as applicable_nhgp,
       trim(master_code_list) as master_code_list,
       case
       when trim(master_code_list) = '1' then 'DIM_' || replace(trim(column_name), '_KEY', '') 
       else '-'
       end as lookup_element_cd,
       trim(vocabulary) as vocabulary,
       trim(classification) as classification,
       trim(data_currency) as data_currency,
       trim(released_version) as released_version,
       trim(created_by) as created_by,
       to_char(created_date,'DD-Mon-YYYY') as created_date,
       trim(last_updated_by) as updated_by,
       to_char(last_update_date, 'DD-Mon-YYYY') as updated_date,
       trim(repository_source) as repository_source,
       trim(repository_table) as repository_table,
       trim(repository_field) as repository_field,
       trim(technical_desc) as technical_desc,
       trim(tx_type) as transformation_type,
       trim(load_type) as load_type,
       trim(load_frequency) as load_frequency,
       trim(data_type) as data_element_type, sort_key
from wanlim.rft_xls_metadata_det
where trim(source_name) in ('ONCDM')
AND obiee IN ('1', '2', '5') -- V25: tentatively exclude obiee = 3 which is for logical data model
--AND domain_cd <> 'D'
order by domain_cd, sub_domain_cd, element_cd;*/

create table wanlim.rft_xls_poc_element_table as
select trim(element_cd) as data_element_id, 
       case 
       when biz_element_name is not null then trim(biz_element_name)
       else 'No Element Name decided yet' 
       end as name,
       '<a href=''javascript:void(0);'' onclick=''activateNode(' || chr(38) || 'quot;' || trim(element_cd) || chr(38)
       || 'quot;)''>' || case 
                         when biz_element_name is not null then trim(biz_element_name)
                         else 'No Element Name decided yet' 
                         end || '</a>' as data_element_name,
       case 
       when biz_element_name is not null then trim(biz_element_name)
       else 'No Element Name decided yet' 
       end as text,
       'data_element' as type, 
       /*case 
       when data_type is not null and data_type <> '-' then trim(data_type)
       when column_name like '%KEY' then 'Number'
       when column_name like '%DATE' then 'Date'
       when column_name like '%TIME' then 'Time'
       else 'Text' 
       end as data_type,*/
       trim(data_type) as data_type,
       trim(sub_domain_cd) as parent_id,
       trim(domain_cd) as grandparent_id,
       case
       when business_desc is not null then trim(business_desc)
       else trim(sub_domain_desc)
       end as business_description,
       trim(business_logic) as business_logic,
       case lower(trim(element_cd_status))
       when 'deprecated' then 'Yes'
       else 'No'
       end as deprecated,
       trim(link_key) as active_element_key,
       trim(element_cd_link) as active_element_link,
       trim(special_note) as special_note,
       case trim(obiee)
       when '1' then 1
       else 0
       end as applicable_obiee,
       case trim(dlwb)
       when '1' then 1
       else 0
       end as applicable_dlwb_silver,
       case trim(applicable_ttsh)
       when '1' then 1
       else 0
       end as applicable_ttsh,
       case trim(applicable_ktph)
       when '1' then 1
       else 0
       end as applicable_ktph,
       case trim(applicable_imh)
       when '1' then 1
       else 0
       end as applicable_imh,
       case trim(applicable_whc)
       when '1' then 1
       else 0
       end as applicable_whc,
       case trim(applicable_nhgp)
       when '1' then 1
       else 0
       end as applicable_nhgp,
       trim(master_code_list) as master_code_list,
       case
       when trim(master_code_list) = '1' then 'DIM_' || replace(trim(column_name), '_KEY', '') 
       else '-'
       end as lookup_element_cd,
       trim(vocabulary) as vocabulary,
       trim(classification) as classification,
       trim(data_currency) as data_currency,
       trim(released_version) as released_version,
       trim(created_by) as created_by,
       to_char(created_date,'DD-Mon-YYYY') as created_date,
       trim(last_updated_by) as updated_by,
       to_char(last_update_date, 'DD-Mon-YYYY') as updated_date,
       trim(repository_source) as repository_source,
       trim(repository_table) as repository_table,
       trim(repository_field) as repository_field,
       trim(technical_desc) as technical_desc,
       trim(tx_type) as transformation_type,
       trim(load_type) as load_type,
       trim(load_frequency) as load_frequency,
       trim(data_type) as data_element_type, sort_key
from wanlim.rft_xls_metadata_det
where trim(source_name) in ('ONCDM')
AND dlwb IN ('1', '2','3') 
--AND domain_cd <> 'D'
order by domain_cd, sub_domain_cd, element_cd;

select * from wanlim.rft_xls_poc_element_table; -- WHERE data_element_id LIKE 'ZZ%';
commit;
-------------------------------------------------------------------------------------------------------------
-- V20: filter off TABLE_NAME = 'DIM_PATIENT_MERGE' as biz_element_name are all blank. 
/*
SELECT * FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM') AND table_name = 'DIM_PATIENT_MERGE';
SELECT * FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM') AND table_name <> 'DIM_PATIENT_MERGE' AND TRIM(biz_element_name) IS NULL AND obiee IN ('1', '2', '5');
SELECT biz_element_name, COUNT(*) FROM wanlim.rft_xls_metadata_det WHERE table_name = 'DIM_PATIENT_MERGE' GROUP BY biz_element_name;*/

SELECT * FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM') AND table_name = 'DIM_PATIENT_MERGE';
SELECT * FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM') AND table_name <> 'DIM_PATIENT_MERGE' AND TRIM(biz_element_name) IS NULL AND dlwb IN ('1', '2');
SELECT biz_element_name, COUNT(*) FROM wanlim.rft_xls_metadata_det WHERE table_name = 'DIM_PATIENT_MERGE' GROUP BY biz_element_name;

-- 20231121: update domain_sort_key, sub_domain_sort_key based on SAYBEETAN.RFT_DAI_DOMAIN_CODE table
SELECT DOMAIN_CD, DOMAIN, DOMAIN_SORT_KEY, SUB_DOMAIN_CD, SUB_DOMAIN, SUB_DOMAIN_SORT_KEY FROM SAYBEETAN.RFT_DAI_DOMAIN_CODE
ORDER BY DOMAIN_SORT_KEY, SUB_DOMAIN_SORT_KEY;

/*
UPDATE wanlim.rft_xls_metadata_det a
SET a.domain_sort_key = (SELECT DISTINCT b.domain_sort_key FROM SAYBEETAN.RFT_DAI_DOMAIN_CODE b WHERE a.domain_cd = b.domain_cd),
a.domain = (SELECT DISTINCT b.domain FROM SAYBEETAN.RFT_DAI_DOMAIN_CODE b WHERE a.domain_cd = b.domain_cd),
a.sub_domain_sort_key = (SELECT b.sub_domain_sort_key FROM SAYBEETAN.RFT_DAI_DOMAIN_CODE b WHERE a.sub_domain_cd = b.sub_domain_cd),
a.sub_domain = (SELECT DISTINCT b.sub_domain FROM SAYBEETAN.RFT_DAI_DOMAIN_CODE b WHERE a.sub_domain_cd = b.sub_domain_cd)
WHERE source_name IN ('ONCDM') AND obiee IN ('1', '2', '5');*/

UPDATE wanlim.rft_xls_metadata_det a
SET a.domain_sort_key = (SELECT DISTINCT b.domain_sort_key FROM SAYBEETAN.RFT_DAI_DOMAIN_CODE b WHERE a.domain_cd = b.domain_cd),
a.domain = (SELECT DISTINCT b.domain FROM SAYBEETAN.RFT_DAI_DOMAIN_CODE b WHERE a.domain_cd = b.domain_cd),
a.sub_domain_sort_key = (SELECT b.sub_domain_sort_key FROM SAYBEETAN.RFT_DAI_DOMAIN_CODE b WHERE a.sub_domain_cd = b.sub_domain_cd),
a.sub_domain = (SELECT DISTINCT b.sub_domain FROM SAYBEETAN.RFT_DAI_DOMAIN_CODE b WHERE a.sub_domain_cd = b.sub_domain_cd)
WHERE source_name IN ('ONCDM') AND dlwb IN ('1', '2','3');

COMMIT;

-- get tree hierarchy: 3 levels (Domain, sub-domain, data-element) (by NUMBER) => output to jstree_hierarchy.csv
-- SELECT DISTINCT sort_key, domain_cd "Level1-Key", sub_domain_cd "Level2-Key", element_cd "Level3-Key"
/*SELECT DISTINCT domain_sort_key, sub_domain_sort_key, sort_key, domain_cd "Level1-Key", sub_domain_cd "Level2-Key", element_cd "Level3-Key", biz_element_name
FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM')
--AND NVL(TRIM(table_name), ' ') <> 'DIM_PATIENT_MERGE' -- V20 --20230328 commented off
AND obiee IN ('1', '2', '5') -- V25: tentatively exclude obiee = 3 which is for logical data model
--AND NOT (domain_cd = 'M' OR sub_domain_cd = 'ZZ_46')  -- WS11: exclude Med Dispense
-- AND domain_cd <> 'D'
-- ORDER BY sort_key, domain_cd, sub_domain_cd, element_cd;
ORDER BY domain_sort_key, sub_domain_sort_key, sort_key;*/

SELECT DISTINCT domain_sort_key, sub_domain_sort_key, sort_key, domain_cd "Level1-Key", sub_domain_cd "Level2-Key", element_cd "Level3-Key", biz_element_name
FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM')
--AND NVL(TRIM(table_name), ' ') <> 'DIM_PATIENT_MERGE' -- V20 --20230328 commented off
AND dlwb IN ('1', '2') -- V25: tentatively exclude obiee = 3 which is for logical data model
--AND NOT (domain_cd = 'M' OR sub_domain_cd = 'ZZ_46')  -- WS11: exclude Med Dispense
-- AND domain_cd <> 'D'
-- ORDER BY sort_key, domain_cd, sub_domain_cd, element_cd;
ORDER BY domain_sort_key, sub_domain_sort_key, sort_key;

-- jstree_hierarchy.csv. After generated csv, remove all columns except Level1-Key, Level2-Key, Level3-Key
-- ONCDM
select "Level1-Key", "Level2-Key", "Level3-Key"
from
(
    SELECT DISTINCT domain_sort_key, sub_domain_sort_key, sort_key, domain_cd "Level1-Key", sub_domain_cd "Level2-Key", element_cd "Level3-Key", biz_element_name
    FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM')
    --AND NVL(TRIM(table_name), ' ') <> 'DIM_PATIENT_MERGE' -- V20 --20230328 commented off
    AND dlwb IN ('1', '2', '3') -- V25: tentatively exclude obiee = 3 which is for logical data model
    --AND NOT (domain_cd = 'M' OR sub_domain_cd = 'ZZ_46')  -- WS11: exclude Med Dispense
    -- AND domain_cd <> 'D'
    -- ORDER BY sort_key, domain_cd, sub_domain_cd, element_cd;
    ORDER BY domain_sort_key, sub_domain_sort_key, sort_key
)
where "Level1-Key" not in ('IV');

-- jstree_hierarchy.csv. After generated csv, remove all columns except Level1-Key, Level2-Key, Level3-Key
-- Interim View
select "Level1-Key", "Level2-Key", "Level3-Key"
from
(
    SELECT DISTINCT domain_sort_key, sub_domain_sort_key, sort_key, domain_cd "Level1-Key", sub_domain_cd "Level2-Key", element_cd "Level3-Key", biz_element_name
    FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM')
    --AND NVL(TRIM(table_name), ' ') <> 'DIM_PATIENT_MERGE' -- V20 --20230328 commented off
    AND dlwb IN ('1', '2', '3') -- V25: tentatively exclude obiee = 3 which is for logical data model
    --AND NOT (domain_cd = 'M' OR sub_domain_cd = 'ZZ_46')  -- WS11: exclude Med Dispense
    -- AND domain_cd <> 'D'
    -- ORDER BY sort_key, domain_cd, sub_domain_cd, element_cd;
    ORDER BY domain_sort_key, sub_domain_sort_key, sort_key
)
where "Level1-Key" in ('IV');

--SELECT * FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM') AND link_key IS NOT NULL AND link_key NOT IN ('-', 'WIP');

--SELECT DISTINCT obiee FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM') AND biz_element_name IS NULL; --= 'Work In-Progress';

DROP TABLE wanlim.rft_xls_poc_jstree_attrs PURGE;

-- get left tree menu attributes => output table to jstree_attrs.csv
-- domain
/*
CREATE TABLE wanlim.rft_xls_poc_jstree_attrs AS
SELECT "id", "name", "text", "type", "parent_id", "data", "href", "target", "ref_src_type", "ref_target_type", "ref_target_id", "ref_target_pid" FROM (
SELECT DISTINCT domain_sort_key, NULL sub_domain_sort_key, -99 sort_key, domain_cd "id", domain "name", domain "text", 'domain' "type", '#' "parent_id", '-' "data", 
'./domain.html' "href", 'basefrm' "target", '-' "ref_src_type", '-' "ref_target_type", '-' "ref_target_id", '-' "ref_target_pid"
FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM')
AND obiee IN ('1', '2', '5') -- V25: tentatively exclude obiee = 3 which is for logical data model
-- AND domain_cd <> 'D'
UNION
-- sub-domain
--SELECT DISTINCT udf_gen_subdomain_cd(sort_key, 5) sort_key, sub_domain_cd "id", sub_domain "name", sub_domain "text", 'sub_domain' "type", domain_cd "parent_id", NULL "data", 
SELECT DISTINCT domain_sort_key, sub_domain_sort_key, -99 sort_key, sub_domain_cd "id", sub_domain "name", sub_domain "text", 'sub_domain' "type", domain_cd "parent_id", NULL "data", 
'./subdomain.html' "href", 'basefrm' "target", NULL "ref_src_type", NULL "ref_target_type", NULL "ref_target_id", NULL "ref_target_pid"
FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM') 
AND obiee IN ('1', '2', '5') -- V25: tentatively exclude obiee = 3 which is for logical data model
--ORDER BY sub_domain_cd;
-- AND domain_cd <> 'D'
UNION
-- data element
SELECT DISTINCT domain_sort_key, sub_domain_sort_key, sort_key, element_cd "id", 
--NVL(TRIM(biz_element_name), 'No Element Name decided yet') "name", 
--NVL(TRIM(biz_element_name), 'No Element Name decided yet') "text", 
NVL(TRIM(biz_element_name), 'Work In-Progress') "name", 
NVL(TRIM(biz_element_name), 'Work In-Progress') "text", 
CASE
    WHEN obiee = '5' THEN 'not_exposed'
    WHEN attribute_type = 'Measure' THEN 'measure'    
    WHEN link_key IS NULL OR link_key = '-' OR link_key = 'N' THEN 'data_element' 
    ELSE 'reference_link'
END "type", 
sub_domain_cd "parent_id", NULL "data", 
CASE
    WHEN TRIM(link_key) IS NULL OR link_key = '-' OR link_key = 'N' THEN './data_element.html' 
    WHEN TRIM(link_key) IS NOT NULL THEN './ref_link.html'
END
"href", 'basefrm' "target", 
CASE 
    WHEN link_key IS NULL OR link_key = '-' OR link_key = 'N' THEN NULL
    WHEN link_key IS NOT NULL THEN 'data_element'
END "ref_src_type", 
NULL "ref_target_type", 
CASE
    WHEN link_key IS NULL OR link_key = '-' OR link_key = 'N' THEN NULL
    WHEN UPPER(link_key ) = 'NEED' THEN sub_domain_cd -- tentatively hardcoded to sub domain
    WHEN link_key IS NOT NULL THEN link_key
    ELSE NULL
END "ref_target_id",
NULL "ref_target_pid"
FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM')
AND obiee IN ('1', '2', '5') -- V25: tentatively exclude obiee = 3 which is for logical data model
--ORDER BY element_cd;
--AND domain_cd <> 'D'
)
ORDER BY 
domain_sort_key, sub_domain_sort_key, sort_key
;*/


CREATE TABLE wanlim.rft_xls_poc_jstree_attrs AS
SELECT "id", "name", "text", "type", "parent_id", "data", "href", "target", "ref_src_type", "ref_target_type", "ref_target_id", "ref_target_pid" FROM (
SELECT DISTINCT domain_sort_key, NULL sub_domain_sort_key, -99 sort_key, domain_cd "id", domain "name", domain "text", 'domain' "type", '#' "parent_id", '-' "data", 
'./domain.html' "href", 'basefrm' "target", '-' "ref_src_type", '-' "ref_target_type", '-' "ref_target_id", '-' "ref_target_pid"
FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM')
AND dlwb IN ('1', '2','3') -- V25: tentatively exclude obiee = 3 which is for logical data model
-- AND domain_cd <> 'D'
UNION
-- sub-domain
--SELECT DISTINCT udf_gen_subdomain_cd(sort_key, 5) sort_key, sub_domain_cd "id", sub_domain "name", sub_domain "text", 'sub_domain' "type", domain_cd "parent_id", NULL "data", 
SELECT DISTINCT domain_sort_key, sub_domain_sort_key, -99 sort_key, sub_domain_cd "id", sub_domain "name", sub_domain "text", 'sub_domain' "type", domain_cd "parent_id", NULL "data", 
'./subdomain.html' "href", 'basefrm' "target", NULL "ref_src_type", NULL "ref_target_type", NULL "ref_target_id", NULL "ref_target_pid"
FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM') 
AND dlwb IN ('1', '2','3') -- V25: tentatively exclude obiee = 3 which is for logical data model
--ORDER BY sub_domain_cd;
-- AND domain_cd <> 'D'
UNION
-- data element
SELECT DISTINCT domain_sort_key, sub_domain_sort_key, sort_key, element_cd "id", 
--NVL(TRIM(biz_element_name), 'No Element Name decided yet') "name", 
--NVL(TRIM(biz_element_name), 'No Element Name decided yet') "text", 
-- changed by NKL 20260203. Change 'Work In-Progress' to 'WIP'
--NVL(TRIM(biz_element_name), 'Work In-Progress') "name", 
--NVL(TRIM(biz_element_name), 'Work In-Progress') "text", 
NVL(TRIM(biz_element_name), 'WIP') "name", 
NVL(TRIM(biz_element_name), 'WIP') "text", 
CASE
    WHEN dlwb = '3' THEN 'not_exposed'
    WHEN attribute_type = 'Measure' THEN 'measure'    
    WHEN link_key IS NULL OR link_key = '-' OR link_key = 'N' THEN 'data_element' 
    ELSE 'reference_link'
END "type", 
sub_domain_cd "parent_id", NULL "data", 
CASE
    WHEN TRIM(link_key) IS NULL OR link_key = '-' OR link_key = 'N' THEN './data_element.html' 
    WHEN TRIM(link_key) IS NOT NULL THEN './ref_link.html'
END
"href", 'basefrm' "target", 
CASE 
    WHEN link_key IS NULL OR link_key = '-' OR link_key = 'N' THEN NULL
    WHEN link_key IS NOT NULL THEN 'data_element'
END "ref_src_type", 
NULL "ref_target_type", 
CASE
    WHEN link_key IS NULL OR link_key = '-' OR link_key = 'N' THEN NULL
    WHEN UPPER(link_key ) = 'NEED' THEN sub_domain_cd -- tentatively hardcoded to sub domain
    WHEN link_key IS NOT NULL THEN link_key
    ELSE NULL
END "ref_target_id",
NULL "ref_target_pid"
FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM')
AND dlwb IN ('1', '2','3') -- V25: tentatively exclude obiee = 3 which is for logical data model
--ORDER BY element_cd;
--AND domain_cd <> 'D'
)
ORDER BY 
domain_sort_key, sub_domain_sort_key, sort_key
;

UPDATE wanlim.rft_xls_poc_jstree_attrs 
SET "data" = NULL, "ref_src_type" = NULL, "ref_target_type" = NULL, "ref_target_id" = NULL, "ref_target_pid" = NULL
WHERE "type" = 'domain';

ALTER TABLE wanlim.rft_xls_poc_jstree_attrs MODIFY "ref_target_type" VARCHAR2(50);
ALTER TABLE wanlim.rft_xls_poc_jstree_attrs MODIFY "ref_target_pid" VARCHAR2(50);

UPDATE wanlim.rft_xls_poc_jstree_attrs tree
SET "ref_target_type" = 
(SELECT DISTINCT type FROM 
(SELECT domain_id id , null parent_id, 'domain' type FROM wanlim.rft_xls_poc_domain_table
UNION
SELECT sub_domain_id id , parent_id, 'sub_domain' type FROM wanlim.rft_xls_poc_sub_domain_table
UNION
SELECT data_element_id id , parent_id, 'data_element' type FROM wanlim.rft_xls_poc_element_table) all_elements
WHERE all_elements.id = tree."ref_target_id"
),
"ref_target_pid" = 
(SELECT DISTINCT parent_id FROM 
(SELECT domain_id id , null parent_id, 'domain' type FROM wanlim.rft_xls_poc_domain_table
UNION
SELECT sub_domain_id id , parent_id, 'sub_domain' type FROM wanlim.rft_xls_poc_sub_domain_table
UNION
SELECT data_element_id id , parent_id, 'data_element' type FROM wanlim.rft_xls_poc_element_table) all_elements
WHERE all_elements.id = tree."ref_target_id"
)
WHERE "type" = 'reference_link' OR "href" LIKE '%ref_link.html%';   -- 20210708: added href = ref_link.html to handle not exposed + ref link element
COMMIT;

-- 20210727
/*
SELECT element_cd, REPLACE(SUBSTR(element_cd, 1, length(sub_domain_cd)), '_0', '_') || REPLACE(REPLACE(SUBSTR(element_cd, length(sub_domain_cd)+1), '_00', '_'),  '_0', '_')
FROM wanlim.rft_xls_metadata_det_workshop_1 WHERE source_name = 'ONCDM' AND obiee IN (1,2,5) ORDER BY 1;  -- User hw pack: ws1: 151, ws2: 381
SELECT * FROM wanlim.rft_xls_metadata_det_workshop_1 WHERE source_name = 'ONCDM' AND obiee IN (1,2,5);  -- 160 = ihis
SELECT COUNT(DISTINCT(element_cd)) FROM wanlim.rft_xls_metadata_det_workshop_1_user WHERE biz_element_name <> '-';    -- 151
SELECT COUNT(DISTINCT(element_cd)) FROM wanlim.rft_xls_metadata_det_workshop_1_ihis WHERE biz_element_name <> '-';    -- 160

SELECT * FROM wanlim.rft_xls_metadata_det_workshop_2 WHERE source_name = 'ONCDM' AND obiee IN (1,2,5) AND biz_element_name NOT LIKE 'WIP%'; 
SELECT COUNT(DISTINCT(element_cd)) FROM wanlim.rft_xls_metadata_det_workshop_2_user WHERE biz_element_name <> '-';    -- 201
SELECT COUNT(DISTINCT(element_cd)) FROM wanlim.rft_xls_metadata_det_workshop_2_ihis WHERE biz_element_name <> '-';    -- 160
*/

SELECT element_cd, REPLACE(SUBSTR(element_cd, 1, length(sub_domain_cd)), '_0', '_') || REPLACE(REPLACE(SUBSTR(element_cd, length(sub_domain_cd)+1), '_00', '_'),  '_0', '_')
FROM wanlim.rft_xls_metadata_det_workshop_1 WHERE source_name = 'ONCDM' AND dlwb IN (1,2) ORDER BY 1;  -- User hw pack: ws1: 151, ws2: 381
SELECT * FROM wanlim.rft_xls_metadata_det_workshop_1 WHERE source_name = 'ONCDM' AND dlwb IN (1,2);  -- 160 = ihis
SELECT COUNT(DISTINCT(element_cd)) FROM wanlim.rft_xls_metadata_det_workshop_1_user WHERE biz_element_name <> '-';    -- 151
SELECT COUNT(DISTINCT(element_cd)) FROM wanlim.rft_xls_metadata_det_workshop_1_ihis WHERE biz_element_name <> '-';    -- 160

/*
SELECT * FROM wanlim.rft_xls_metadata_det_workshop_2 WHERE source_name = 'ONCDM' AND obiee IN (1,2,5) AND biz_element_name NOT LIKE 'WIP%'; 
SELECT COUNT(DISTINCT(element_cd)) FROM wanlim.rft_xls_metadata_det_workshop_2_user WHERE biz_element_name <> '-';    -- 201
SELECT COUNT(DISTINCT(element_cd)) FROM wanlim.rft_xls_metadata_det_workshop_2_ihis WHERE biz_element_name <> '-';    -- 160
*/

SELECT * FROM wanlim.rft_xls_metadata_det_workshop_2 WHERE source_name = 'ONCDM' AND dlwb IN (1,2) AND biz_element_name NOT LIKE 'WIP%'; 
SELECT COUNT(DISTINCT(element_cd)) FROM wanlim.rft_xls_metadata_det_workshop_2_user WHERE biz_element_name <> '-';    -- 201
SELECT COUNT(DISTINCT(element_cd)) FROM wanlim.rft_xls_metadata_det_workshop_2_ihis WHERE biz_element_name <> '-';    -- 160

/*
-- tentatively patch element_name with -? for easy reference in ONCDM 
SELECT * from wanlim.rft_xls_poc_jstree_attrs WHERE "type" NOT IN ('domain', 'sub_domain') AND UPPER("name") LIKE 'WIP%';

-- to generate next homework pack listing for checking. Not necessary to run when just refresh metadata
UPDATE wanlim.rft_xls_poc_jstree_attrs SET "text" = "text" || '-?' WHERE "type" NOT IN ('domain', 'sub_domain') AND "id" IN 
(
SELECT a.element_cd
FROM wanlim.rft_xls_metadata_det a
LEFT JOIN wanlim.rft_xls_metadata_det_workshop_tracking b ON TRIM(a.element_cd) = TRIM(b.element_cd)
WHERE a.source_name = 'ONCDM' AND NVL(a.obiee,0) IN (1,2,5) AND (b.element_cd IS NULL) --AND a.biz_element_name NOT LIKE '%WIP%' --AND d.element_cd IS NULL
) AND UPPER("name") NOT LIKE 'WIP%';    -- assume all WIP arenot to be released for current homework pack
-- 232 rows updated.-- 234 rows updated. -- 365 rows updated.
COMMIT;
*/


-- to generate jstree_attrs.csv
-- ONCDM
SELECT * FROM wanlim.rft_xls_poc_jstree_attrs
where udf_get_domain_cd("id"||'_') not in ('IV'); --  WHERE "type" = 'reference_link';

-- to generate jstree_attrs.csv
-- Interim View
-- update ref_link to be null
update wanlim.rft_xls_poc_jstree_attrs
set "href" = case when "type" = 'sub_domain'
                  then './subdomain.html'
                  when "type" = 'domain'
                  then './domain.html'
                  else  './data_element.html'
            end
where udf_get_domain_cd("id"||'_') in ('IV');

commit;

SELECT * FROM wanlim.rft_xls_poc_jstree_attrs
where udf_get_domain_cd("id"||'_') in ('IV'); --  WHERE "type" = 'reference_link';

SELECT * FROM wanlim.rft_xls_poc_jstree_attrs
where "name" like '%BSA%';

----------------------------------

--SQL to extract the ONCDM data elements listing 
/*
SELECT --element_cd, 
domain, sub_domain, biz_element_name, 
TO_CHAR(created_date, 'dd/mm/yyyy') created_date, 
TO_CHAR(NVL(last_update_date, created_date), 'dd/mm/yyyy') last_update_date, business_desc, --source_ref,
Classification, classification_exception, --, classification_exception_attached, tx_type
repository_source, repository_table, repository_field
FROM rft_xls_metadata_det WHERE source_name = 'ONCDM' AND obiee IN (1,2,5) --AND biz_element_name NOT LIKE '%WIP%' - Note: for DLWB include all
ORDER BY DOMAIN_SORT_KEY, SUB_DOMAIN_SORT_KEY, DATA_ELEMENT_SORT_KEY;
*/
SELECT --element_cd, 
domain, sub_domain, biz_element_name, 
TO_CHAR(created_date, 'dd/mm/yyyy') created_date, 
TO_CHAR(NVL(last_update_date, created_date), 'dd/mm/yyyy') last_update_date, business_desc, --source_ref,
Classification, classification_exception, --, classification_exception_attached, tx_type
repository_source, repository_table, repository_field
FROM wanlim.rft_xls_metadata_det WHERE source_name = 'ONCDM' AND dlwb IN (1,2) --AND biz_element_name NOT LIKE '%WIP%' - Note: for DLWB include all
ORDER BY DOMAIN_SORT_KEY, SUB_DOMAIN_SORT_KEY, DATA_ELEMENT_SORT_KEY;

-- added by NKL on 20260122 to check Wan Keong left tree order vs NKL right panel order (eg domain, sub domain)
-- if nothing is returned, everything is fine
select aaa.*
from
(
    select row_number() over ( order by domain_sort_key, sub_domain_sort_key, sort_key ) as rnum, a.*
    from
    (
        SELECT DISTINCT domain_sort_key, sub_domain_sort_key, sort_key, domain_cd "Level1-Key", sub_domain_cd "Level2-Key", element_cd "Level3-Key", biz_element_name
        FROM wanlim.rft_xls_metadata_det WHERE source_name IN ('ONCDM')
        --AND NVL(TRIM(table_name), ' ') <> 'DIM_PATIENT_MERGE' -- V20 --20230328 commented off
        AND dlwb IN ('1', '2', '3') -- V25: tentatively exclude obiee = 3 which is for logical data model
        --AND NOT (domain_cd = 'M' OR sub_domain_cd = 'ZZ_46')  -- WS11: exclude Med Dispense
        -- AND domain_cd <> 'D'
        -- ORDER BY sort_key, domain_cd, sub_domain_cd, element_cd;
        ORDER BY domain_sort_key, sub_domain_sort_key, sort_key
    ) a
) aaa
    left join (
        select row_number() over ( order by domain_sort_key, sub_domain_sort_key, sort_key, domain_cd, sub_domain_cd, element_cd ) as rnum, aa.*
        from nhgppr.rft_xls_poc_element_table aa
        order by domain_sort_key, sub_domain_sort_key, sort_key, domain_cd, sub_domain_cd, element_cd
    ) b
        on aaa.rnum = b.rnum
        and aaa."Level3-Key" = b.data_element_id
    where b.rnum is null;
-- end of addition

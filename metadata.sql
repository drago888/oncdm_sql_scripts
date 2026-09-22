
-- Note: need to execute RFT_XLS_METADATA_CONSTRAINTS.sql for 1st time to create the table and populate the data. Subsequently run, no need to run this script again.

set define off;

-- when export the xml, remember to export as utf8

-- modified by NKL on 20260205
-- as no one is using the <example> thingy anymore (althought the script still exists and is not removed), thus no need to keep business_desc, business_logic, special_note as clob
-- at the moment only above mentioned field is using this function
/*
create or replace FUNCTION UDF_CONVERT_UTF8_TO_ASCII(str clob)
return clob
is
    v_final clob;
begin
    return str;
end;
/
*/
create or replace FUNCTION UDF_CONVERT_UTF8_TO_ASCII(str varchar2)
return varchar2
is
    v_final varchar2(4000);
begin
    return str;
end;
/
-- end of modification

-- below function is no longer in use
/*
create or replace FUNCTION UDF_CONVERT_UTF8_TO_ASCII(str clob)
return clob
is
    v_final clob;
begin
    select str into v_final from dual;

    -- replace acute accent C2 B4 to single quote
    select regexp_replace(v_final, '(' ||chr(192)||'{1}' || chr(180) || '{1})', '''')
    into v_final
    from dual;

    -- replace middle dot C2 B7 to dot
    select regexp_replace(v_final, '(' ||chr(192)||'{1}' || chr(183) || '{1})', '.')
    into v_final
    from dual;

    -- replace vulgar fraction  one quarter C2 BC to 1/4
    select regexp_replace(v_final, '(' ||chr(192)||'{1}' || chr(188) || '{1})', '1/4')
    into v_final
    from dual;  

    -- replace vulgar fraction  one half C2 BD to 1/2
    select regexp_replace(v_final, '(' ||chr(192)||'{1}' || chr(189) || '{1})', '1/2')
    into v_final
    from dual;  

    -- replace vulgar fraction three quarters C2 BE to 3/4
    select regexp_replace(v_final, '(' ||chr(192)||'{1}' || chr(190) || '{1})', '3/4')
    into v_final
    from dual;  

    -- replace Multiplication sign C3 97 with x
    select regexp_replace(v_final, '(' ||chr(193)||'{1}' || chr(151) || '{1})', 'x')
    into v_final
    from dual;

    -- replace division sign C3 b7 with /
    select regexp_replace(v_final, '(' ||chr(193)||'{1}' || chr(183) || '{1})', '/')
    into v_final
    from dual;


     -- remove NO-BREAK space  C2 a0  /
    select regexp_replace(v_final, '(' ||chr(192)||'{1}' || chr(160) || '{1})', '')
    into v_final
    from dual;

    -- remove HYPHEN e2 80 90 with '-'
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(144) || '{1})', '-')
    into v_final
    from dual;    

     -- remove NON BREAKING HYPHEN e2 80 91 with '-'
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(145) || '{1})', '-')
    into v_final
    from dual;    

     -- remove figure dash e2 80 92 with '-'
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(146) || '{1})', '-')
    into v_final
    from dual;  

     -- remove en dash e2 80 93 with '-'
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(147) || '{1})', '-')
    into v_final
    from dual;  

     -- remove em dash e2 80 94 with '-'
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(148) || '{1})', '-')
    into v_final
    from dual;  

     -- remove left single qutation mark e2 80 98 with '-'
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(152) || '{1})', '''')
    into v_final
    from dual;  

     -- remove right single qutation mark e2 80 99 with '-'
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(153) || '{1})', '''')
    into v_final
    from dual;  

     -- remove single low-9 qutation mark e2 80 9A with '-'
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(154) || '{1})', '''')
    into v_final
    from dual;      

     -- remove single high reversed-9 qutation mark e2 80 9B with quote
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(155) || '{1})', '''')
    into v_final
    from dual;      

     -- remove left double quotation mark e2 80 9C with double quote
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(156) || '{1})', '"')
    into v_final
    from dual;  

     -- replace right double quotation mark e2 80 9D with double quote
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(157) || '{1})', '"')
    into v_final
    from dual;  

     -- replace double low-9 quotation mark e2 80 9E with double quote
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(158) || '{1})', '"')
    into v_final
    from dual;  

      -- replace double high-reversed-9 quotation mark e2 80 9F with double quote
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(159) || '{1})', '"')
    into v_final
    from dual;  

      -- replace prime e2 80 B2 with double quote
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(178) || '{1})', '''')
    into v_final
    from dual;  

      -- replace double prime e2 80 B3 with double quote
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(179) || '{1})', '"')
    into v_final
    from dual;  

      -- replace reversed prime e2 80 B5 with double quote
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(181) || '{1})', '''')
    into v_final
    from dual;  

      -- replace reversed double prime e2 80 B6 with double quote
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(182) || '{1})', '"')
    into v_final
    from dual;  

      -- replace caret e2 80 B8 with double quote
    select regexp_replace(v_final, '(' ||chr(226)||'{1}' || chr(128) || '{1}' || chr(184) || '{1})', '"')
    into v_final
    from dual;  

    return v_final;
end;
/
*/

-- subdomain_cd will consists of 2 portion 
-- 1. Alphabet
-- 2. Number
-- Eg A_1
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

-- element_cd will consists of 3 portion 
-- 1. Alphabet
-- 2. Number
-- 3. Number
-- Eg A_1_2
create or replace function udf_gen_element_cd(p_element_cd varchar, p_second_part_length int, p_third_part_length int) 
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

-- will get the domain from element_cd
create or replace function udf_get_domain_cd(p_element_cd varchar)
return varchar
is
    l_domain_cd varchar(500);
begin
    select SUBSTR(p_element_cd, 1, INSTR(p_element_cd, '_', 1, 1) - 1) into l_domain_cd from dual;

    return l_domain_cd;
end;
/
-- select udf_get_domain_cd('A_2_22') from dual;

-- will get the subdomain from element_cd
create or replace function udf_get_sub_domain_cd(p_element_cd varchar)
return varchar
is
    l_sub_domain_cd varchar(500);
begin
    select SUBSTR(p_element_cd, 1, INSTR(p_element_cd, '_', 1, 2) - 1) into l_sub_domain_cd from dual;

    return l_sub_domain_cd;
end;
/
-- select udf_get_sub_domain_cd('A_2_22') from dual;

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

-- get the element_number from the element_cd
-- eg A_1_2 will obtain 2
create or replace function udf_get_element_cd(p_element_cd varchar)
return varchar
is
    l_sub_domain_cd varchar(500);
begin
    select SUBSTR(p_element_cd, INSTR(p_element_cd, '_', 1, 2) + 1) into l_sub_domain_cd from dual;

    return l_sub_domain_cd;
end;
/

create or replace function udf_gen_concat_subdomain_cd(p_subdomain_cd varchar, p_second_part_length int)
return varchar
is
    l_element_cd varchar(500);
begin
    with DATA as
    (
        select p_subdomain_cd from dual
    )
    select listagg(p_subdomain_cd,',')
           within group (order by lvl)
    into l_element_cd
    from
    (
         select udf_gen_subdomain_cd(trim(regexp_substr(p_subdomain_cd, '[^,]+', 1, LEVEL)), 2)  p_subdomain_cd, LEVEL as lvl
         from DATA a
         connect by regexp_substr(p_subdomain_cd, '[^,]+', 1, LEVEL) IS NOT NULL
    );

    return l_element_cd;
end;
/

-- if source_table is not empty and has more than 1 elements (separated by comma), suffix each source_table element with p_lookup_table followed by '_'
create or replace function udf_gen_master_code_source_table(p_source_table varchar, p_lookup_table varchar)
return varchar
is
    l_master_code varchar(4000) := '';
    l_begin_pos number := 1;
    l_end_pos number := 0;
begin
    if nvl(length(trim(p_source_table)),0) = 0 then
        return '';
    end if;
    
    LOOP
        l_end_pos := instr(p_source_table, ',', l_begin_pos);
        -- comma not found
        IF l_end_pos = 0 THEN
            l_end_pos := length(p_source_table)+1;
        end if;
        
        l_master_code := l_master_code || ',' || p_lookup_table || '_' || trim(SUBSTR(p_source_table, l_begin_pos, l_end_pos - l_begin_pos ));
        l_begin_pos := l_end_pos + 1;
        EXIT WHEN l_begin_pos > length(p_source_table);
    END LOOP;
    

    l_master_code := substr(l_master_code,2, length(l_master_code)-1);

    return l_master_code;
end;



drop table rft_xls_metadata_excld_ref_lnk_contxt purge;
create table rft_xls_metadata_excld_ref_lnk_contxt as
select '                      ' as subdomain_cd
from dual;

-- exclude DATE Dimension and TIME Dimension
insert into rft_xls_metadata_excld_ref_lnk_contxt values ('ZZ_1');
insert into rft_xls_metadata_excld_ref_lnk_contxt values ('ZZ_6');
commit;


--truncate table rft_xls_metadata_master_code



--select udf_get_element_cd('A_12_345') from dual;
/*
select udf_gen_subdomain_cd('A_123',5)
from dual;

select udf_gen_subdomain_cd('A_123_456',5)
from dual;

select udf_gen_concat_subdomain_cd('A_1,A_2',2) from dual;

select udf_gen_element_cd('A_1_23',2,3)
from dual;

create table rft_xls_common_det as
select *
from rft_xls_metadata_det;

create table rft_xls_person_det as
select *
from rft_xls_metadata_det;

truncate table rft_xls_common_det;
truncate table rft_xls_person_det;
truncate table rft_xls_metadata_det;

select *
from  saybeetan.rft_xls_metadata_det
where s_no = 10
Work In Progress
DIM_GENDER

select * from saybeetan.rft_xls_dai_srctable
where --schema = 'EDW' and 
TABLE_NAME = 'DIM_STAFF' and COLUMN_NAME like '%PROV_%'
order by column_id

select *
from saybeetan.rft_xls_dai_column_summary 
where table_name = 'DIM_DATE'
order by column_id


select distinct table_name
from saybeetan.rft_xls_dai_column_summary 
order by table_name
--EDW

select * from saybeetan.rft_dai_domain_code

select * from saybeetan.rft_dai_element_track

select * from saybeetan.rft_dai_src_datamart 
-- all datamarts

select * from saybeetan.rft_xls_dai_table_summary -- required - means whether to study


select distinct domain, sub_domain from saybeetan.rft_xls_metadata_det  
where domain_cd = 'ZZ'-- final table

create table rft_xls_metadata_det as
select *
from saybeetan.rft_xls_metadata_det;

truncate table rft_xls_metadata_det;

select *
from saybeetan.rft_xls_metadata_det
order by s_no;

select a.*, element_cd as orig_element_cd
from saybeetan.rft_xls_metadata_det_person a
where sub_domain_cd = 'A_16'
   and element_cd = 'A_16_5'

select *
from rft_xls_metadata_det
where trim(pairing) = 'O_4_42'
    and obiee in ('1','2','3','4','5')

select *
from rft_xls_metadata_smallest_pair_cd
where pairing = 'O_1_1'
where element_cd_smallest like '%###%'

truncate table  rft_xls_metadata_det_operation

create table rft_xls_metadata_det_operation as
select *
from saybeetan.rft_xls_metadata_det_person

update rft_xls_metadata_det_operation
set pairing = '-'
where element_cd in ('O_3_1','D_3_1','O_3_3','D_3_3','O_3_4','D_3_4')
    and source_name = 'ONCDM'

commit;


select *
from rft_xls_metadata_det
order by element_cd, source_name

update rft_xls_metadata_det_operation
set pairing =  'O' || replace(substr(pairing,2,9999),'O','0')
where pairing like '%OO%'

select 'O' || replace(substr(pairing,2,9999),'O','0')
from rft_xls_metadata_det_operation
where pairing like '%OO%'

602

*/



drop table  rft_xls_metadata_det purge;

-- modified by NKL on 20260205
-- as no one is using the <example> thingy anymore (althought the script still exists and is not removed), thus no need to keep business_desc, business_logic, special_note as clob
-- at the moment only above mentioned field is using this function
-- note that they will still be a possiblity that business_desc, business_logic and special_note exceeding 4000 characters. Due to replacing space with &nbsp;
-- If so, change FUNCTION UDF_CONVERT_UTF8_TO_ASCII back to the clob version
--
-- why is there a sort_key column? Originally the project starts off without domain_sort_key, sub_domain_sort_key and data_element_sort_key
-- thus we create a field sort_key to assist in ordering the elements
-- After those fields are added in, to minimize code changes, we retain the sort_key column and just update it to the correct value

/*
create table rft_xls_metadata_det as
select  S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE) as special_note,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC) as BUSINESS_LOGIC,MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC) as BUSINESS_DESC,to_clob(DOMAIN_DESC) as DOMAIN_DESC,to_clob(SUB_DOMAIN_DESC) as SUB_DOMAIN_DESC,LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC) as TECHNICAL_DESC,TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,SOURCE_SCHEMA,SOURCE_TABLE,SOURCE_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_LOGIC) as technical_logic, attribute_type, ref_link_context, data_element_sort_key , domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, cast(null as varchar2(400)) as domain_attached, cast(null as varchar2(20)) as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_operation a
--from meilinkoay.rft_xls_metadata_det_operation a
--where domain_cd <> 'D'
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_LOGIC), attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_common a
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_LOGIC), attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_person a
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_LOGIC), attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_financial a
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_LOGIC), attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_condition a
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_LOGIC), attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_medication a
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_LOGIC), attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_procedure a
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_LOGIC), attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from SAYBEETAN.RFT_XLS_METADATA_DET_CLINICALCHARTING a
union all  -- KIV first
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_LOGIC), attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from SAYBEETAN.RFT_XLS_METADATA_DET_APPOINTMENT a
;
*/

create table rft_xls_metadata_det as
select  S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE) as special_note,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC) as BUSINESS_LOGIC,MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC) as BUSINESS_DESC,to_clob(DOMAIN_DESC) as DOMAIN_DESC,to_clob(SUB_DOMAIN_DESC) as SUB_DOMAIN_DESC,LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC) as TECHNICAL_DESC,TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,SOURCE_SCHEMA,SOURCE_TABLE,SOURCE_FIELD,TECHNICAL_LOGIC as technical_logic, attribute_type, ref_link_context, data_element_sort_key , domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, cast(null as varchar2(400)) as domain_attached, cast(null as varchar2(20)) as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_operation a
--from meilinkoay.rft_xls_metadata_det_operation a
--where domain_cd <> 'D'
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),TECHNICAL_LOGIC, attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_common a
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),TECHNICAL_LOGIC, attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_person a
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),TECHNICAL_LOGIC, attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_financial a
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),TECHNICAL_LOGIC, attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_condition a
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),TECHNICAL_LOGIC, attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_medication a
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),TECHNICAL_LOGIC, attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_procedure a
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),TECHNICAL_LOGIC, attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from SAYBEETAN.RFT_XLS_METADATA_DET_CLINICALCHARTING a
union all  
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),TECHNICAL_LOGIC, attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from SAYBEETAN.RFT_XLS_METADATA_DET_APPOINTMENT a
union all
select S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,UDF_CONVERT_UTF8_TO_ASCII(SPECIAL_NOTE),UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_LOGIC),MASTER_CODE_LIST,VOCABULARY,UDF_CONVERT_UTF8_TO_ASCII(BUSINESS_DESC),to_clob(DOMAIN_DESC),to_clob(SUB_DOMAIN_DESC),LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,UDF_CONVERT_UTF8_TO_ASCII(TECHNICAL_DESC),TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,cast(SOURCE_SCHEMA as varchar(4000)),cast(SOURCE_TABLE as varchar(4000)),cast(SOURCE_FIELD as varchar(4000)),TECHNICAL_LOGIC, attribute_type, ref_link_context, data_element_sort_key, domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, sub_domain_attached, null as domain_attached, null as logic_domain, source_ref, CLASSIFICATION_EXCEPTION, CLASSIFICATION_EXCEPTION_ATTACHED, dlwb
from saybeetan.rft_xls_metadata_det_interim_vw
;
-- end of modification



-- element_cd_link is for deprecated link to active element

-- To help meilin and jun to check that eventually, the physical_relationship is filled in when master_code = 1
-- To run only when they request
select *
from rft_xls_metadata_det
where dlwb in ('1','2','3')
    and master_code_list = '1'
    and nvl(trim(PHYSICAL_RELATIONSHIP),'-') = '-'
    and source_name = 'ONCDM';
    
-- master code mapping (for unspecified)
drop table rft_xls_metadata_master_code purge;
create table rft_xls_metadata_master_code as
select '                      ' as element_cd,
       '                                                               ' as master_code_table_name
from dual;

insert into  rft_xls_metadata_master_code values ('O_2_25','DIM_MOVEMENT_TYPE');
insert into  rft_xls_metadata_master_code values ('O_2_97','DIM_CLASSIFICATION_TYPE');
insert into  rft_xls_metadata_master_code values ('O_2_21','DIM_MOVEMENT_TYPE');
-- 20240408
insert into  rft_xls_metadata_master_code values ('E_3_21', 'ZC_NOTE_TYPE_IP 22 Sep 2023');
insert into  rft_xls_metadata_master_code values ('E_3_26', 'ZC_RPT_COSIGN_STAT 29 Jan 2024');
insert into  rft_xls_metadata_master_code values ('E_3_28', 'ZC_CLINICAL_SVC 09 Oct 2023');
insert into  rft_xls_metadata_master_code values ('E_3_29', 'ZC_NOTE_SER 29 Jan 2024');
insert into  rft_xls_metadata_master_code values ('E_3_30', 'ZC_NOTE_STATUS 22 Sep 2023');
-- 20251121
insert into  rft_xls_metadata_master_code values ('A_5_3', 'DIM_CODESET_EPIC_ZC_EMPY_STATUS');
insert into  rft_xls_metadata_master_code values ('M_2_28', 'a');
insert into  rft_xls_metadata_master_code values ('M_7_43', 'DIM_CODESET_EPIC_ZC_MAR_RSLT');

-- update physical_relationship to a (open a.xlsx) as vba not handling excel file not found
-- not required as we are no longer using vba
/*
insert into rft_xls_metadata_master_code
select element_cd, 'a'
from rft_xls_metadata_det
where dlwb in ('1','2','3')
    and master_code_list = '1'
    and nvl(trim(PHYSICAL_RELATIONSHIP),'-') = '-'
    and source_name = 'ONCDM';
    
commit;
*/

UPDATE rft_xls_metadata_master_code SET master_code_table_name = TRIM(master_code_table_name) WHERE LENGTH(TRIM(master_code_table_name)) > 0;
commit;

-- end of ONCDM

-- use the below block if doing CCDR
/*
-- logic_domain could be Domain, SubDomain, Element
-- logic_domain is required due to design of ONCDM tables not fulfilling CCDR needs
truncate table rft_xls_metadata_det;

insert into rft_xls_metadata_det
select  S_NO,DOMAIN_CD,DOMAIN,SUB_DOMAIN_NO,SUB_DOMAIN_CD,SUB_DOMAIN,SOURCE_NO,SOURCE_NAME,TABLE_NO,TABLE_NAME,COLUMN_ID,COLUMN_NAME,ELEMENT_CD,HIGHLIGHT,BIZ_ELEMENT_NAME,LOGICAL_ELEMENT_NAME,COL_LEN,QUERY,WHO,IHIS_REPLY,APPLICABLE_SAP,APPLICABLE_EPOS,APPLICABLE_EPIC,OBIEE,APPLICABLE_TTSH,APPLICABLE_KTPH,APPLICABLE_IMH,APPLICABLE_WHC,APPLICABLE_NHGP,SPECIAL_NOTE,cast(BUSINESS_LOGIC as varchar(4000)) as BUSINESS_LOGIC,MASTER_CODE_LIST,VOCABULARY,cast(BUSINESS_DESC as varchar(4000)) as BUSINESS_DESC,to_clob(DOMAIN_DESC) as DOMAIN_DESC,to_clob(SUB_DOMAIN_DESC) as SUB_DOMAIN_DESC,LINK_KEY,RELATIONSHIP_IND,ELEMENT_CD_STATUS,ELEMENT_CD_LINK,PAIRING,LOGICAL_LINKING,REPOSITORY_SOURCE,REPOSITORY_TABLE,REPOSITORY_FIELD,cast(TECHNICAL_DESC as varchar(4000)) as TECHNICAL_DESC,TX_TYPE,LOAD_TYPE,LOAD_FREQUENCY,DATA_CURRENCY,DATA_TYPE,CLASSIFICATION,RELEASED_VERSION,CREATED_BY,CREATED_DATE,LAST_UPDATED_BY,LAST_UPDATE_DATE,INITIAL_LOAD_DATE,LOAD_DATE,LOGICAL_RELATIONSHIP,PHYSICAL_RELATIONSHIP,SOURCE_SCHEMA,SOURCE_TABLE,SOURCE_FIELD,TECHNICAL_LOGIC, attribute_type, ref_link_context, data_element_sort_key , domain_sort_key, sub_domain_sort_key, nvl(data_element_sort_key, udf_get_element_cd(element_cd)) as sort_key, attached as biz_logic_file, null as sub_domain_attached, null as domain_attached, 'Domain' as logic_domain, null as source_ref, null as CLASSIFICATION_EXCEPTION, null as CLASSIFICATION_EXCEPTION_ATTACHED, obiee as dlwb
from TMP_CCDR a;

commit;
*/
-- end of CCDR
-- commented added by NKL on 20260204
-- below update will only affect CCDR
-- ONCDM is not required as they will populate the respective field
update rft_xls_metadata_det
set sub_domain_attached = biz_logic_file, biz_logic_file = null
where logic_domain = 'SubDomain';

update rft_xls_metadata_det
set domain_attached = biz_logic_file, biz_logic_file = null
where logic_domain = 'Domain';

update rft_xls_metadata_det
set biz_element_name = replace(replace(biz_element_name, chr(13),''), chr(10),'');

commit;
-- end of addition

-- add .pdf extension if attached is not null
--update rft_xls_metadata_det
--set biz_logic_file = biz_logic_file || '.pdf'
--where biz_logic_file is not null;


update rft_xls_metadata_det
set domain_desc=replace(domain_desc,chr(13),''), sub_domain_desc=replace(sub_domain_desc,chr(13),''), business_logic=replace(business_logic, chr(13),''), business_desc=replace(business_desc, chr(13),'') ;

commit;


set define off;
-- below will change all except first and second starting space to &nbsp;
---------------------------------------------------------------------------
-- change the space to &nbsp; for the below fields
update rft_xls_metadata_det
    set business_logic = replace(business_logic,' ', '&nbsp;'), 
        technical_logic = replace(technical_logic,' ', '&nbsp;'),  
        business_desc = replace(business_desc,' ', '&nbsp;'), 
        domain_desc  = replace(domain_desc,' ', '&nbsp;'),
        sub_domain_desc = replace(sub_domain_desc,' ', '&nbsp;'), 
        technical_desc = replace(technical_desc,' ', '&nbsp;');

commit;

-- commented by NKL on 20260204
-- below script will delete away one &nbsp; and add in a space
update rft_xls_metadata_det
    set business_logic = regexp_replace(business_logic,'&nbsp;((&nbsp;)*)', ' \1'),
        technical_logic = regexp_replace(technical_logic,'&nbsp;((&nbsp;)*)', ' \1'),
        business_desc = regexp_replace(business_desc,'&nbsp;((&nbsp;)*)', ' \1'),
        domain_desc  = regexp_replace(domain_desc,'&nbsp;((&nbsp;)*)', ' \1'),
        sub_domain_desc = regexp_replace(sub_domain_desc,'&nbsp;((&nbsp;)*)', ' \1'),
        technical_desc = regexp_replace(technical_desc,'&nbsp;((&nbsp;)*)', ' \1');

commit;

update rft_xls_metadata_det
    set business_logic = regexp_replace(business_logic,'&nbsp;((&nbsp;)*)', ' \1'),
        technical_logic = regexp_replace(technical_logic,'&nbsp;((&nbsp;)*)', ' \1'),
        business_desc = regexp_replace(business_desc,'&nbsp;((&nbsp;)*)', ' \1'),
        domain_desc  = regexp_replace(domain_desc,'&nbsp;((&nbsp;)*)', ' \1'),
        sub_domain_desc = regexp_replace(sub_domain_desc,'&nbsp;((&nbsp;)*)', ' \1'),
        technical_desc = regexp_replace(technical_desc,'&nbsp;((&nbsp;)*)', ' \1');

commit;

-- below will change all the funny open quotes and close quotes to standard quotes. (ASCII 145, 146 to ASCII 39)
update rft_xls_metadata_det
    set business_logic = replace(replace(business_logic,chr(145),''''),chr(146),''''),
        technical_logic = replace(replace(technical_logic,chr(145),''''),chr(146),''''),
        business_desc = replace(replace(business_desc,chr(145),''''),chr(146),''''),
        technical_desc = replace(replace(technical_desc,chr(145),''''),chr(146),''''),
        special_note = replace(replace(special_note,chr(145),''''),chr(146),'''');
        
commit;

-- get any non ascii for business_logic, technical_logic, business_desc, technical_desc, domain_desc, sub_domain_desc
/*
select element_cd, biz_element_name, business_logic, replace(translate(business_logic, convert(business_logic, 'us7ascii'), 'x'), 'x') non_ascii_business_logic,
                                     technical_logic, replace(translate(technical_logic, convert(technical_logic, 'us7ascii'), 'x'), 'x') non_ascii_tech_logic,
                                     business_desc, replace(translate(business_desc, convert(business_desc, 'us7ascii'), 'x'), 'x') as non_ascii_business_desc,
                                     technical_desc, replace(translate(technical_desc, convert(technical_desc, 'us7ascii'), 'x'), 'x') non_ascii_tech_desc,
                                     domain_desc, replace(translate(domain_desc, convert(domain_desc, 'us7ascii'), 'x'), 'x') non_ascii_domain_desc,
                                     sub_domain_desc, replace(translate(sub_domain_desc, convert(sub_domain_desc, 'us7ascii'), 'x'), 'x') non_ascii_sub_domain_desc,
                                     special_note, replace(translate(special_note, convert(special_note, 'us7ascii'), 'x'), 'x') non_ascii_special_note
from rft_xls_metadata_det
where length(technical_logic) > 4000
    replace(translate(business_logic, convert(business_logic, 'us7ascii'), 'x'), 'x') is not null
    --or replace(translate(technical_logic, convert(technical_logic, 'us7ascii'), 'x'), 'x') is not null
    or replace(translate(business_desc, convert(business_desc, 'us7ascii'), 'x'), 'x') is not null
    or replace(translate(technical_desc, convert(technical_desc, 'us7ascii'), 'x'), 'x') is not null
    or replace(translate(domain_desc, convert(domain_desc, 'us7ascii'), 'x'), 'x') is not null
    or replace(translate(sub_domain_desc, convert(sub_domain_desc, 'us7ascii'), 'x'), 'x') is not null
    or replace(translate(special_note, convert(special_note, 'us7ascii'), 'x'), 'x') is not null;
    */

-----------------------------------------------------------------------------------
set define on;

/*
Added by NKL 20260203

There are cases of link_key with multiple links separated by commas. Thus the code to split out the concatenated links.
However, as at 20260204, there is no such cases with link_keys separated by commas

See file "03 Working_List_Operation_v3.1.xlsx" dated 20210224. 
Eg element_cd = 'O_1_3', biz_element_name = 'Institution', link_key is 'ZZ_3, ZZ_5'
Note that I don't know the exact matching ZZ file, but based on 20260204 loaded data, 
ZZ_3 = Institution
ZZ_5 = Organization Unit

Definition
-----------
Source refers to any records with link_key not null or '-' and dlwb in ('1','2','3') and source_name = 'ONCDM'
Target refers to those elements with sub_domain_cd  equal to Source link_key and dlwb in ('1','2') and source_name = 'ONCDM'.

Logic for reference Link
------------------------

Ref_link_context_element will be populated using the below logic

if there is no '^' in the source ref_link_context field, will concatenate source ref_link_context with space, followed by target ref_link_context
If there is '^', will insert target ref_link_context in the position of ^


Eg. for element_cd 'O_2_33' (Adm Type), link_key = 'ZZ_9' and ref_link_context = 'Adm'

Thus Source link_key = 'ZZ_9', Source ref_link_context = 'Adm'

Target will be 
1. element_cd = 'ZZ_9_14', ref_link_context = 'Type Grp', thus concat result will be Adm Type Grp
2. element_cd = 'ZZ_9_5', ref_link_context = 'Type Desc', thus concat result will be Adm Type Desc
3. element_cd = 'ZZ_9_3', ref_link_context = 'Type Code', thus concat result will be Adm Type Code
4. element_cd = 'ZZ_9_1', ref_link_context = 'Type Key', thus concat result will be Adm Type Key

But if source ref_link_context has a '^', eg 'New ^ For Patient'
for target 1 - Type Grp, result will New Type Grp For Patient

*/

drop table rft_xls_poc_ref_link_split purge;

/*
create table rft_xls_poc_ref_link_split as
select t.sub_domain_cd,
       t.element_cd, 
       t.link_key,
       trim(upper(regexp_substr(t.link_key,'[^,]+', 1, commas.column_value))) as link_element_cd
from rft_xls_metadata_det t,
    table(cast(multiset(select level from dual connect by level <= length(regexp_replace(t.link_key, '[^,]+')) + 1) as sys.odcinumberlist)) commas
where t.obiee in ('1','2','5')
    and t.link_key is not null
    and trim(t.link_key) <> '-'
    and trim(upper(t.link_key)) <> 'WIP'
    and trim(upper(t.source_name)) = 'ONCDM'
order by t.sub_domain_cd, element_cd, link_element_cd;
*/

create table rft_xls_poc_ref_link_split as
select t.sub_domain_cd,
       t.element_cd, 
       t.link_key,
       trim(upper(regexp_substr(t.link_key,'[^,]+', 1, commas.column_value))) as link_element_cd
from rft_xls_metadata_det t,
    table(cast(multiset(select level from dual connect by level <= length(regexp_replace(t.link_key, '[^,]+')) + 1) as sys.odcinumberlist)) commas
where t.dlwb in ('1','2','3')
    and t.link_key is not null
    and trim(t.link_key) <> '-'
    and trim(upper(t.link_key)) <> 'WIP'
    and trim(upper(t.source_name)) = 'ONCDM'
order by t.sub_domain_cd, element_cd, link_element_cd;

drop table rft_xls_poc_ref_link_context purge;

/*
create table rft_xls_poc_ref_link_context as
select a.element_cd, a.link_key, a.link_element_cd, 
      --trim(nvl(t.ref_link_context, t.biz_element_name)) as target_element_name, 
      trim(t.ref_link_context) as target_element_name,
      t.element_cd as target_element_cd,
      --trim(nvl(s.ref_link_context, s.biz_element_name)) as source_element_name, 
      trim(s.ref_link_context) as source_element_name, 
      t.sub_domain_sort_key, t.sort_key
from rft_xls_poc_ref_link_split a
left join rft_xls_metadata_excld_ref_lnk_contxt b
    on a.link_element_cd = trim(upper(b.subdomain_cd))
inner join rft_xls_metadata_det t
    on a.link_element_cd = trim(upper(t.sub_domain_cd))
    and t.obiee in ('1')
    and trim(upper(t.source_name)) = 'ONCDM' 
inner join rft_xls_metadata_det s
    on a.element_cd = s.element_cd
    and s.obiee in ('1','2','5')
    and trim(upper(s.source_name)) = 'ONCDM'
where b.subdomain_cd is null
order by element_cd, target_element_cd, t.sort_key;
*/

create table rft_xls_poc_ref_link_context as
select a.element_cd, a.link_key, a.link_element_cd, 
      --trim(nvl(t.ref_link_context, t.biz_element_name)) as target_element_name, 
      trim(t.ref_link_context) as target_element_name,
      t.element_cd as target_element_cd,
      --trim(nvl(s.ref_link_context, s.biz_element_name)) as source_element_name, 
      trim(s.ref_link_context) as source_element_name, 
      t.sub_domain_sort_key, t.sort_key
from rft_xls_poc_ref_link_split a
left join rft_xls_metadata_excld_ref_lnk_contxt b
    on a.link_element_cd = trim(upper(b.subdomain_cd))
inner join rft_xls_metadata_det t
    on a.link_element_cd = trim(upper(t.sub_domain_cd))
    and t.dlwb in ('1','2')
    and trim(upper(t.source_name)) = 'ONCDM' 
inner join rft_xls_metadata_det s
    on a.element_cd = s.element_cd
    and s.dlwb in ('1','2','3')
    and trim(upper(s.source_name)) = 'ONCDM'
where b.subdomain_cd is null
order by element_cd, target_element_cd, t.sort_key;

drop table rft_xls_poc_ref_link_json purge;

/*
create table rft_xls_poc_ref_link_json as
select d.element_cd, 
   case when b.element_cd is null
   then '
   {
       "link_elements" : [
               { "subdomain_cd" : "' || trim(upper(d.link_key)) || '",
                    "ref_link_context" : [ ]
               }
       ]
   }'
   else '{
   "link_elements" : [' || listagg(b.sub_domain_context, ',') within group (order by b.link_element_cd) || '
      ]
   }'
   end as ref_link_json 
from rft_xls_metadata_det d
left join 
(
    select element_cd, link_element_cd, min(json_header) || listagg(json_details, ',') within group (order by element_cd, sub_domain_sort_key, sort_key) || min(json_footer) as sub_domain_context
    from
    (
        select element_cd, target_element_cd, link_element_cd,  '
               { "subdomain_cd" : "' || trim(upper(link_element_cd)) || '",
                    "ref_link_context" : [' as json_header,
               '         {
                            "element_name" : "' || 
                                case when instr(source_element_name,'^') <= 0
                                     then trim(source_element_name) || ' ' || trim(target_element_name) 
                                     else replace(trim(source_element_name), '^',  trim(target_element_name))
                                end
                                || '"
                         }' as json_details,
               '
                    ]
               }' as json_footer,
               sub_domain_sort_key, sort_key, instr(source_element_name,'^') as caret_pos
        from rft_xls_poc_ref_link_context
        order by element_cd, sub_domain_sort_key, sort_key
    ) a
    group by element_cd, link_element_cd
) b
    on b.element_cd = d.element_cd
where d.obiee in ('1','2','5')
    and d.link_key is not null
    and trim(d.link_key) <> '-'
    and trim(upper(d.link_key)) <> 'WIP'
    and trim(upper(d.source_name)) = 'ONCDM'
group by d.element_cd, b.element_cd, d.link_key, d.sub_domain_sort_key, d.sort_key
order by d.element_cd, d.sub_domain_sort_key, d.sort_key;
*/
-- fix result of string concatenation is too long
/*
create table rft_xls_poc_ref_link_json as
select d.element_cd, 
   case when b.element_cd is null
   then '
   {
       "link_elements" : [
               { "subdomain_cd" : "' || trim(upper(d.link_key)) || '",
                    "ref_link_context" : [ ]
               }
       ]
   }'
   else '{
   "link_elements" : [' || listagg(b.sub_domain_context, ',') within group (order by b.link_element_cd) || '
      ]
   }'
   end as ref_link_json 
from rft_xls_metadata_det d
left join 
(
    select element_cd, link_element_cd, min(json_header) || listagg(json_details, ',') within group (order by element_cd, sub_domain_sort_key, sort_key) || min(json_footer) as sub_domain_context
    from
    (
        select element_cd, target_element_cd, link_element_cd,  '
               { "subdomain_cd" : "' || trim(upper(link_element_cd)) || '",
                    "ref_link_context" : [' as json_header,
               '         {
                            "element_name" : "' || 
                                case when instr(source_element_name,'^') <= 0
                                     then trim(source_element_name) || ' ' || trim(target_element_name) 
                                     else replace(trim(source_element_name), '^',  trim(target_element_name))
                                end
                                || '"
                         }' as json_details,
               '
                    ]
               }' as json_footer,
               sub_domain_sort_key, sort_key, instr(source_element_name,'^') as caret_pos
        from rft_xls_poc_ref_link_context
        order by element_cd, sub_domain_sort_key, sort_key
    ) a
    group by element_cd, link_element_cd
) b
    on b.element_cd = d.element_cd
where d.dlwb in ('1','2','3')
    and d.link_key is not null
    and trim(d.link_key) <> '-'
    and trim(upper(d.link_key)) <> 'WIP'
    and trim(upper(d.source_name)) = 'ONCDM'
group by d.element_cd, b.element_cd, d.link_key, d.sub_domain_sort_key, d.sort_key
order by d.element_cd, d.sub_domain_sort_key, d.sort_key;
*/
create table rft_xls_poc_ref_link_json as
select d.element_cd, 
   case when b.element_cd is null
   then to_clob('
   {
       "link_elements" : [
               { "subdomain_cd" : "' || trim(upper(d.link_key)) || '",
                    "ref_link_context" : [ ]
               }
       ]
   }')
   else to_clob('{
   "link_elements" : [') 
        --|| listagg(b.sub_domain_context, ',') within group (order by b.link_element_cd) 
        ||  substr(                        -- 1. Removes the first delimiter
                XMLCast(                     -- 2. Casts result to a clob and escapes any XML escaped characters
                    XMLAgg(                    -- 3. Aggregates the XMLElements into a single result
                        XMLElement(E, ',', b.sub_domain_context) -- 4. Delimits the text using a comma, into XML Elements. Each value is comma + item appended.
                        order by b.link_element_cd            -- 5. this orders the list according to lvl
                    ) as clob                  -- 2.
                ), 2                         -- 1.
            )
        || to_clob('
      ]
   }')
   end as ref_link_json 
from rft_xls_metadata_det d
left join 
(
    select element_cd, link_element_cd, 
            min(json_header) || 
            --listagg(json_details, ',') within group (order by element_cd, sub_domain_sort_key, sort_key) 
            substr(                        -- 1. Removes the first delimiter
                XMLCast(                     -- 2. Casts result to a clob and escapes any XML escaped characters
                    XMLAgg(                    -- 3. Aggregates the XMLElements into a single result
                        XMLElement(E, ',', json_details) -- 4. Delimits the text using a comma, into XML Elements. Each value is comma + item appended.
                        order by element_cd, sub_domain_sort_key, sort_key             -- 5. this orders the list according to lvl
                    ) as clob                  -- 2.
                ), 2                         -- 1.
            )
            || min(json_footer) as sub_domain_context
    from
    (
        select element_cd, target_element_cd, link_element_cd,  '
               { "subdomain_cd" : "' || trim(upper(link_element_cd)) || '",
                    "ref_link_context" : [' as json_header,
               '         {
                            "element_name" : "' || 
                                case when instr(source_element_name,'^') <= 0
                                     then trim(source_element_name) || ' ' || trim(target_element_name) 
                                     else replace(trim(source_element_name), '^',  trim(target_element_name))
                                end
                                || '"
                         }' as json_details,
               '
                    ]
               }' as json_footer,
               sub_domain_sort_key, sort_key, instr(source_element_name,'^') as caret_pos
        from rft_xls_poc_ref_link_context
        order by element_cd, sub_domain_sort_key, sort_key
    ) a
    group by element_cd, link_element_cd
) b
    on b.element_cd = d.element_cd
where d.dlwb in ('1','2','3')
    and d.link_key is not null
    and trim(d.link_key) <> '-'
    and trim(upper(d.link_key)) <> 'WIP'
    and trim(upper(d.source_name)) = 'ONCDM'
group by d.element_cd, b.element_cd, d.link_key, d.sub_domain_sort_key, d.sort_key
order by d.element_cd, d.sub_domain_sort_key, d.sort_key;

-- removed by NKL 20260128 as pairing no longer needed
/*
drop table rft_xls_metadata_smallest_pair_cd purge;

-- get the smallest element_cd in a group of pairings
-- changed by NKL on 20260122 to synchronize with Wan Keong method to determine sort_key
create table rft_xls_metadata_smallest_pair_cd as
select pairing, min(data_element_sort_key) as sort_key
from rft_xls_metadata_det 
where trim(pairing) not in ('-')
    and pairing is not null
    --and dlwb in ('1','2','3')
    --and source_name = 'ONCDM'
group by pairing;
*/
-- end of removal
    
/*
create table rft_xls_metadata_smallest_pair_cd as
select pairing, element_cd as element_cd_smallest, sort_key
from (
    select trim(pairing_full) as pairing_full, 
           min(element_cd_full) as element_cd_full,
           SUBSTR(min(element_cd_full), 1, INSTR(min(element_cd_full), '_', 1, 1)) || 
               TRIM(Leading 0 from TO_CHAR(SUBSTR(min(element_cd_full), INSTR(min(element_cd_full), '_', 1, 1)+1,  INSTR(min(element_cd_full), '_', 1, 2)-(INSTR(min(element_cd_full), '_', 1, 1)+1))))
               || '_' || TRIM(Leading 0 from TO_CHAR(SUBSTR(min(element_cd_full), INSTR(min(element_cd_full), '_', 1, 2) + 1))) as element_cd,
           SUBSTR(trim(pairing_full), 1, INSTR(trim(pairing_full), '_', 1, 1)) || 
               TRIM(Leading 0 from TO_CHAR(SUBSTR(trim(pairing_full), INSTR(trim(pairing_full), '_', 1, 1)+1,  INSTR(trim(pairing_full), '_', 1, 2)-(INSTR(trim(pairing_full), '_', 1, 1)+1))))
               || '_' || TRIM(Leading 0 from TO_CHAR(SUBSTR(trim(pairing_full), INSTR(trim(pairing_full), '_', 1, 2) + 1))) as pairing,
           min(sort_key) as sort_key
    from (
        select udf_gen_element_cd(x.element_cd, 5, 10) as element_cd_full,
               --udf_gen_element_cd(y.pairing, 5, 10) as pairing_full,
               udf_gen_element_cd(x.pairing, 5, 10) as pairing_full,
               --y.pairing,
               x.pairing,
               x.element_cd,
               --y.sort_key
               x.sort_key
        from rft_xls_metadata_det x
        -- removed by NKL 20260122
        --inner join rft_xls_metadata_det y
        --    on x.element_cd = y.element_cd
        --    and y.source_name = 'ONCDM'
        -- end of removal
        --where trim(y.pairing) not in ('-')
        --    and y.pairing is not null
        where trim(x.pairing) not in ('-')
            and x.pairing is not null
            and x.dlwb in ('1','2','3')
            --and y.pairing = 'O_4_42'
            -- added by NKL 20260122
            and x.source_name = 'ONCDM'
            -- end of addition
        -- removed by NKL 20260122 to synchronize with Wan Keong method of determining sort_key
        /*
        union
        -- handle cases when pairing is obiee for ONCDM = 0 but others is not
        select udf_gen_element_cd(x.element_cd, 5, 10) as element_cd_full,
               udf_gen_element_cd(x.pairing, 5, 10) as pairing_full,
               x.pairing,
               x.element_cd,
               y.sort_key
        from rft_xls_metadata_det x
        inner join rft_xls_metadata_det y
            on trim(x.pairing) = trim(y.element_cd)
            and y.source_name = 'ONCDM'
        where trim(x.pairing) not in ('-')
            and x.pairing is not null
            and x.source_name = 'ONCDM'
            --and y.element_cd = 'O_4_42'
        */
    /*)
    group by trim(pairing_full)
); */
-- end of removal
--------------------------------------------------------------------------
/*
    update RFT_XLS_POC_RELATIONSHIP
    set element_cd =            SUBSTR(element_cd, 1, INSTR(element_cd, '_', 1, 1)) || 
               TRIM(Leading 0 from TO_CHAR(SUBSTR(element_cd, INSTR(element_cd, '_', 1, 1)+1,  INSTR(element_cd, '_', 1, 2)-(INSTR(element_cd, '_', 1, 1)+1))))
               || '_' || TRIM(Leading 0 from TO_CHAR(SUBSTR(element_cd, INSTR(element_cd, '_', 1, 2) + 1)));

    update RFT_XLS_POC_RELATIONSHIP
    set subdomain_cd =            SUBSTR(subdomain_cd, 1, INSTR(subdomain_cd, '_', 1, 1)) || 
               TRIM(Leading 0 from TO_CHAR(SUBSTR(subdomain_cd, INSTR(subdomain_cd, '_', 1, 1)+1,  9999)));

select *
from RFT_XLS_POC_RELATIONSHIP;

rollback;

commit;
*/
-- scripts for relationship
-- select * from RFT_XLS_POC_RELATIONSHIP
-----------------------------------------------------------------------------
--     Physical relationship
-----------------------------------------------------------------------------

/*
Added by NKL 20260203

Relationship will be based on physical_relationship and relationship_ind = 'Y'

If physical_relationship is element_cd, will use the repository table and field to set the relationship.
If physical_relationship is 'XXXX.YYYY', will use XXX as repository table and YYY as repository_field.
After that, tied to repository_table and repository_field of source

end of addition
*/
drop table RFT_XLS_EXCLUDE_RS purge;

/*
create table RFT_XLS_EXCLUDE_RS as
select 'DIM_DATE' as table_name
from dual
union
select 'DIM_TIME' as table_name
from dual;
*/

create table RFT_XLS_EXCLUDE_RS as
select 'DIM_DATE' as REPOSITORY_TABLE
from dual
union
select 'DIM_TIME' as REPOSITORY_TABLE
from dual;

drop table RFT_XLS_POC_RELATIONSHIP_DET purge;

/*
create table RFT_XLS_POC_RELATIONSHIP_DET as
select *
from rft_xls_metadata_det
where source_name = 'ONCDM'
    and obiee in ('1','2','4','5')
    and physical_relationship not like 'ZZ_xx';
*/
create table RFT_XLS_POC_RELATIONSHIP_DET as
select *
from rft_xls_metadata_det
where source_name = 'ONCDM'
    and dlwb in ('1','2','3')
    and physical_relationship not like 'ZZ_xx';

drop table RFT_XLS_POC_RS_Y purge;

create table RFT_XLS_POC_RS_Y as
select *
from RFT_XLS_POC_RELATIONSHIP_DET
where relationship_ind = 'Y'
  and physical_relationship <> '-';


-- physical relationship split
drop table RPT_XLS_POC_RS_SPLIT purge;

-- this is required as some of the physical relationship have comments in it.
-- eg dim_language.language_key. In ETL spec, think it is not document correctly.
-- added by NKL 20260204
-- physical_relationship can contains element_cd 
-- eg O_1_1 or
-- DIM_CODESET.CODESET_KEY   (table.field) or
-- or abovementioned with commments
--
-- There are cases of physical_relationship with multiple relationships separated by commas. Thus the code to split out the concatenated relationship.
-- However, as at 20260204, there is no such cases with physical_relationship separated by commas
--
-- See file "03 Working_List_Operation_v3.1.xlsx" dated 20210224. 
-- for element_cd = 'O_1_3' (Institution), physical_relationship = 'ZZ_3_1, ZZ_5_1'
-- I don't know the ZZ file that is synchronize with this file, but based on 20260204 data
-- ZZ_3_1 = Inst Key
-- ZZ_5_1 = OU Key
-- end of addition
-- should be using relationship not physical_relationship as physical_relationship will contain comments.
create table RPT_XLS_POC_RS_SPLIT as
select distinct element_cd,physical_relationship, upper(trim(regexp_substr(substr(physical_relationship, 1, case instr(physical_relationship, '.', 1, 2)
                                                                                when 0 then 99999999
                                                                                else instr(physical_relationship, '.', 1, 2) - 1
                                                                                end),
                                               '[^,]+', 1, level))) as relationship
from RFT_XLS_POC_RELATIONSHIP_DET
where physical_relationship is not null
    and physical_relationship <> 'ZZ_xx'
    and physical_relationship <> '-'
    and physical_relationship <> 'WIP'
connect by regexp_substr(substr(physical_relationship, 1, case instr(physical_relationship, '.', 1, 2)
                                                                                when 0 then 99999999
                                                                                else instr(physical_relationship, '.', 1, 2) - 1
                                                                                end),
                                               '[^,]+', 1, level) is not null
order by element_cd;

drop table RPT_XLS_POC_RS_UNFOUND_TABLES purge;

-- Get all those tables without matching element. Thus DIM_CODESET.XXX will fall in this table whereas ZZ_X_X will not
create table RPT_XLS_POC_RS_UNFOUND_TABLES as
select a.*, SYS_GUID() as element_cd
from (
    select distinct relationship, substr(relationship, 1, instr(relationship,'.',1,1) - 1) as rs_table, substr(relationship, instr(relationship,'.',1,1) + 1, 9999999) as rs_column
    from RPT_XLS_POC_RS_SPLIT
    where instr(relationship, '.', 1, 1) > 0
) a;


-- relationship temp 
drop table RPT_XLS_POC_RS_TEMP purge;

/*
create table RPT_XLS_POC_RS_TEMP as
select distinct a.domain_cd, a.sub_domain_cd, nvl(c.domain_cd, e.domain_cd) as lookup_domain_cd, nvl(c.sub_domain_cd, e.sub_domain_cd) as lookup_sub_domain_cd,
       a.source_name, a.element_cd, a.data_type as lookup_dataType, case when f.table_name is null and nvl(c.element_cd, nvl(e.element_cd, d.element_cd)) is not null
                                                                    then case nvl(c.table_name, nvl(e.table_name, d.rs_table))
                                                                                   when a.table_name then 'N'  -- same table
                                                                                   when d.rs_table then 'N'    -- in tables not found in ONCDM
                                                                                   else 'Y' 
                                                                                   end
                                                                    else 'N'
                                                                    end as lookup_dataModel,
       --nvl(c.element_cd, nvl(e.element_cd, b.element_cd)) as lookup_element,
       nvl(c.element_cd, nvl(e.element_cd, d.element_cd)) as lookup_element,
       --'LT' || SYS_GUID() as lookup_table_id, 
       nvl(c.table_name, nvl(e.table_name, d.rs_table)) as lookup_table,
       --'LC' || SYS_GUID() as lookup_col_id, 
       nvl(c.column_name, nvl(e.column_name, d.rs_column)) as lookup_col,
       'PK' as lookup_key, '1 to N' as relationship_key, 
       --'ST' || SYS_GUID() as source_table_id, 
       a.table_name as source_table,
       --'SC' || SYS_GUID() as source_col_id, 
       a.column_name as source_col,
       'FK' as source_key, 
       a.physical_relationship as remark,
       a.data_type as source_datatype
from RFT_XLS_POC_RS_Y a
left join RPT_XLS_POC_RS_SPLIT b
    on a.element_cd = b.element_cd
left join rft_xls_metadata_det c
    on b.relationship = c.element_cd
    and c.source_name = 'ONCDM'
left join RPT_XLS_POC_RS_UNFOUND_TABLES d
    on upper(trim(b.relationship)) = upper(trim(d.relationship))
left join (
    select b.*
    from (
        select table_name, column_name, min(element_cd) as element_cd
        from RFT_XLS_POC_RELATIONSHIP_DET
        group by table_name, column_name
    ) a
    inner join RFT_XLS_POC_RELATIONSHIP_DET b
       on a.element_cd = b.element_cd
) e
    on upper(d.rs_table) = upper(e.table_name)
    and upper(d.rs_column) = upper(e.column_name)
left join RFT_XLS_EXCLUDE_RS f
    on nvl(c.table_name, nvl(e.table_name, d.rs_table)) = f.table_name;
*/
   
/* 
create table RPT_XLS_POC_RS_TEMP as
select distinct a.domain_cd, a.sub_domain_cd, nvl(c.domain_cd, e.domain_cd) as lookup_domain_cd, nvl(c.sub_domain_cd, e.sub_domain_cd) as lookup_sub_domain_cd,
       a.source_name, a.element_cd, a.data_type as lookup_dataType, case when f.REPOSITORY_TABLE is null and nvl(c.element_cd, nvl(e.element_cd, d.element_cd)) is not null
                                                                    then case nvl(c.REPOSITORY_TABLE, nvl(e.REPOSITORY_TABLE, d.rs_table))
                                                                                   when a.REPOSITORY_TABLE then 'N'  -- same table
                                                                                   when d.rs_table then 'N'    -- in tables not found in ONCDM
                                                                                   else 'Y' 
                                                                                   end
                                                                    else 'N'
                                                                    end as lookup_dataModel,
       --nvl(c.element_cd, nvl(e.element_cd, b.element_cd)) as lookup_element,
       nvl(c.element_cd, nvl(e.element_cd, d.element_cd)) as lookup_element,
       --'LT' || SYS_GUID() as lookup_table_id, 
       nvl(c.REPOSITORY_TABLE, nvl(e.REPOSITORY_TABLE, d.rs_table)) as lookup_table,
       --'LC' || SYS_GUID() as lookup_col_id, 
       nvl(c.REPOSITORY_FIELD, nvl(e.REPOSITORY_FIELD, d.rs_column)) as lookup_col,
       'PK' as lookup_key, '1 to N' as relationship_key, 
       --'ST' || SYS_GUID() as source_table_id, 
       a.REPOSITORY_TABLE as source_table,
       --'SC' || SYS_GUID() as source_col_id, 
       a.REPOSITORY_FIELD as source_col,
       'FK' as source_key, 
       a.physical_relationship as remark,
       a.data_type as source_datatype
from RFT_XLS_POC_RS_Y a
left join RPT_XLS_POC_RS_SPLIT b
    on a.element_cd = b.element_cd
left join rft_xls_metadata_det c
    on b.relationship = c.element_cd
    and c.source_name = 'ONCDM'
left join RPT_XLS_POC_RS_UNFOUND_TABLES d
    on upper(trim(b.relationship)) = upper(trim(d.relationship))
left join (
    select b.*
    from (
        select REPOSITORY_TABLE, REPOSITORY_FIELD, min(element_cd) as element_cd
        from RFT_XLS_POC_RELATIONSHIP_DET
        group by REPOSITORY_TABLE, REPOSITORY_FIELD
    ) a
    inner join RFT_XLS_POC_RELATIONSHIP_DET b
       on a.element_cd = b.element_cd
) e
    on upper(d.rs_table) = upper(e.REPOSITORY_TABLE)
    and upper(d.rs_column) = upper(e.REPOSITORY_FIELD)
left join RFT_XLS_EXCLUDE_RS f
    on nvl(c.REPOSITORY_TABLE, nvl(e.REPOSITORY_TABLE, d.rs_table)) = f.REPOSITORY_TABLE;
    
update RPT_XLS_POC_RS_TEMP
set lookup_key = 'FK',
    relationship_key = 'N to N'
where lookup_table like '%FCT_%'
    or 
    lookup_table like '%FCV_%';
*/

-- modified on 27/11/2025
-- if physical_relationship is DIM_CODESET., we will not get the minimum element_cd with same repository_table and repository_field
-- comment by NKL 20260204
-- RFT_XLS_POC_RS_Y vs RFT_XLS_POC_RELATIONSHIP_DET -> RFT_XLS_POC_RELATIONSHIP_DET contains physical_relationship = '-'
-- RFT_XLS_POC_RS_Y vs RPT_XLS_POC_RS_SPLIT -> RFT_XLS_POC_RS_Y contains physical_relationship = 'WIP'
-- table c will only contains those physical_relationship that is of element_cd (eg ZZ_2_1). Thus DIM_GENDER.GENDER_KEY will not appear in table c
-- table e will get those physical_relationship eg DIM_GENDER.GENDER_KEY and find corresponding elements that have same repository_table and repository_field.
-- in the script, nvl(e.element_cd, d.element_cd) will get the element_cd of table e if corresponding repository_table and repository_field can be found.
--  otherwise, will return the original element_cd for those DIM_GENDER.GENDER_KEY physical_relationship
--
-- To summarize, if physical_relationship is ZZ_XX_YY, will link to that element_cd and get the results (thus those relationship ZZ_XXX will fail as it is not element level)
--               if physical_relationship is DIM_GENDER.GENDER_KEY, will link to min(element_cd) for those repository_tabla and repository_field = DIM_GENDER.GENDER_KEY
--               if still can't match, will return the DIM_GENDER_GENDER_KEY
--
-- Lookup_DataModel will be N if is exclude table (RFT_XLS_EXCLUDE_RS) or
--                            if physical_relationship is not found in ONCDM Navigator or
--                            source repository_table is same as physical_relationship table (this will cause issue if current_table has links to itself (for non normalized tables)
--                                    eg   EMP with fields ID, RO_ID
--                                    RO_ID might point to ID
--                            thus table a - Element_cd = 'E_1_1' with physical_relationship = 'E_1_2' where element_cd = 'E_1_1' is the EMP.ID and 'E_1_2' is the EMP.RO_ID
--                            in the above scenario, will be wrongly tagged as N (both repository_table are the same) even though both E_1_1 and E_1_2 exists in ONCDM navigator
--                  otherwise will be Y
-- However as Lookup_DataModel is not been used for generating of right panel, we will ignore it but still leave it there as maybe generating of relationship diagrams require it
--
-- RPT_XLS_POC_RS_UNFOUND_TABLES will have already distinct the relationship thus no possiblity of repeated records
-- end of comment
create table RPT_XLS_POC_RS_TEMP as
select distinct a.domain_cd, a.sub_domain_cd, nvl(c.domain_cd, e.domain_cd) as lookup_domain_cd, nvl(c.sub_domain_cd, e.sub_domain_cd) as lookup_sub_domain_cd,
       a.source_name, a.element_cd, a.data_type as lookup_dataType, case when f.REPOSITORY_TABLE is null and nvl(c.element_cd, nvl(e.element_cd, d.element_cd)) is not null
                                                                    then case nvl(c.REPOSITORY_TABLE, nvl(e.REPOSITORY_TABLE, d.rs_table))
                                                                                   when a.REPOSITORY_TABLE then 'N'  -- same table
                                                                                   when d.rs_table then 'N'    -- in tables not found in ONCDM
                                                                                   else 'Y' 
                                                                                   end
                                                                    else 'N'
                                                                    end as lookup_dataModel,
       --nvl(c.element_cd, nvl(e.element_cd, b.element_cd)) as lookup_element,
       nvl(c.element_cd, nvl(e.element_cd, d.element_cd)) as lookup_element,
       --'LT' || SYS_GUID() as lookup_table_id, 
       nvl(c.REPOSITORY_TABLE, nvl(e.REPOSITORY_TABLE, d.rs_table)) as lookup_table,
       --'LC' || SYS_GUID() as lookup_col_id, 
       nvl(c.REPOSITORY_FIELD, nvl(e.REPOSITORY_FIELD, d.rs_column)) as lookup_col,
       'PK' as lookup_key, '1 to N' as relationship_key, 
       --'ST' || SYS_GUID() as source_table_id, 
       a.REPOSITORY_TABLE as source_table,
       --'SC' || SYS_GUID() as source_col_id, 
       a.REPOSITORY_FIELD as source_col,
       'FK' as source_key, 
       a.physical_relationship as remark,
       a.data_type as source_datatype,
       -- added by NKL 20260204
       c.element_cd as table_c_element_cd, 
       e.element_cd as table_e_element_cd, 
       d.element_cd as table_d_element_cd,
       b.element_cd as table_b_element_cd,
       b.relationship as table_b_relationship
       -- end of addition
from RFT_XLS_POC_RS_Y a
left join RPT_XLS_POC_RS_SPLIT b
    on a.element_cd = b.element_cd
left join rft_xls_metadata_det c
    --on b.relationship = c.element_cd
    -- modified by NKL 20260204
    on trim(upper(b.relationship)) = trim(upper(c.element_cd))
    and c.source_name = 'ONCDM'
left join RPT_XLS_POC_RS_UNFOUND_TABLES d
    on upper(trim(b.relationship)) = upper(trim(d.relationship))
left join (
    select b.*
    from (
        select REPOSITORY_TABLE, REPOSITORY_FIELD, min(element_cd) as element_cd
        from RFT_XLS_POC_RELATIONSHIP_DET
        where Upper(REPOSITORY_TABLE) <> 'DIM_CODESET'
        group by REPOSITORY_TABLE, REPOSITORY_FIELD
    ) a
    inner join RFT_XLS_POC_RELATIONSHIP_DET b
       on a.element_cd = b.element_cd
) e
    on upper(d.rs_table) = upper(e.REPOSITORY_TABLE)
    and upper(d.rs_column) = upper(e.REPOSITORY_FIELD)
left join RFT_XLS_EXCLUDE_RS f
    on nvl(c.REPOSITORY_TABLE, nvl(e.REPOSITORY_TABLE, d.rs_table)) = f.REPOSITORY_TABLE;
    
update RPT_XLS_POC_RS_TEMP
set lookup_key = 'FK',
    relationship_key = 'N to N'
where lookup_table like '%FCT_%'
    or 
    lookup_table like '%FCV_%';
    
commit;


drop table RFT_XLS_POC_RELATIONSHIP purge;

create table RFT_XLS_POC_RELATIONSHIP as
select a.domain_cd, a.sub_domain_cd as subdomain_cd, 
       nvl(a.lookup_domain_cd, substr(a.lookup_element, 1, instr(a.lookup_element, '_', 1, 1)-1)) as lookup_domain_cd, 
       nvl(a.lookup_sub_domain_cd,  substr(a.lookup_element, 1, instr(a.lookup_element, '_', 1, 2)-1))  as lookup_subdomain_cd, a.source_name, a.element_cd, a.lookup_datatype, a.lookup_datamodel, a.lookup_element as lookup_element_cd, 
       'LT' || SYS_GUID() as lookup_table_id, 
        a.lookup_table,
       'LC' || SYS_GUID() as lookup_col_id, 
       a.lookup_col, a.lookup_key, a.relationship_key, 
       'ST' || SYS_GUID() as source_table_id, 
       a.source_table,
       'SC' || SYS_GUID() as source_col_id, 
       a.source_col, a.source_key, a.remark, a.source_datatype
from RPT_XLS_POC_RS_TEMP a
where a.source_table is not null
order by a.element_cd;

drop table RFT_XLS_POC_ALL_TABLES purge;

/*
create table RFT_XLS_POC_ALL_TABLES as
select SYS_GUID() as id, table_name
from (
    select lookup_table as table_name
    from RFT_XLS_POC_RELATIONSHIP 
    union 
    select source_table as table_name
    from RFT_XLS_POC_RELATIONSHIP 
);
*/
create table RFT_XLS_POC_ALL_TABLES as
select SYS_GUID() as id, REPOSITORY_TABLE
from (
    select lookup_table as REPOSITORY_TABLE
    from RFT_XLS_POC_RELATIONSHIP 
    union 
    select source_table as REPOSITORY_TABLE
    from RFT_XLS_POC_RELATIONSHIP 
);

drop table RFT_XLS_POC_ALL_TABLES_COL purge;

/*
create table RFT_XLS_POC_ALL_TABLES_COL as
select SYS_GUID() as id, table_name, col_name
from (
    select lookup_table as table_name, lookup_col as col_name
    from RFT_XLS_POC_RELATIONSHIP 
    union 
    select source_table as table_name, source_col as col_name
    from RFT_XLS_POC_RELATIONSHIP 
);
*/
create table RFT_XLS_POC_ALL_TABLES_COL as
select SYS_GUID() as id, REPOSITORY_TABLE, REPOSITORY_FIELD
from (
    select lookup_table as REPOSITORY_TABLE, lookup_col as REPOSITORY_FIELD
    from RFT_XLS_POC_RELATIONSHIP 
    union 
    select source_table as REPOSITORY_TABLE, source_col as REPOSITORY_FIELD
    from RFT_XLS_POC_RELATIONSHIP 
);

/*
update RFT_XLS_POC_RELATIONSHIP a
set lookup_table_id = (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES b
    where a.lookup_table = b.table_name
) 
where exists (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES b
    where a.lookup_table = b.table_name
);
*/
update RFT_XLS_POC_RELATIONSHIP a
set lookup_table_id = (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES b
    where a.lookup_table = b.REPOSITORY_TABLE
) 
where exists (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES b
    where a.lookup_table = b.REPOSITORY_TABLE
);

/*
update RFT_XLS_POC_RELATIONSHIP a
set source_table_id = (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES b
    where a.source_table = b.table_name
) 
where exists (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES b
    where a.source_table = b.table_name
);
*/

update RFT_XLS_POC_RELATIONSHIP a
set source_table_id = (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES b
    where a.source_table = b.REPOSITORY_TABLE
) 
where exists (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES b
    where a.source_table = b.REPOSITORY_TABLE
);

commit;

/*
update RFT_XLS_POC_RELATIONSHIP a
set lookup_col_id = (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES_COL b
    where a.lookup_table = b.table_name
      and a.lookup_col = b.col_name
) 
where exists (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES_COL b
    where a.lookup_table = b.table_name
      and a.lookup_col = b.col_name
);
*/

update RFT_XLS_POC_RELATIONSHIP a
set lookup_col_id = (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES_COL b
    where a.lookup_table = b.REPOSITORY_TABLE
      and a.lookup_col = b.REPOSITORY_FIELD
) 
where exists (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES_COL b
    where a.lookup_table = b.REPOSITORY_TABLE
      and a.lookup_col = b.REPOSITORY_FIELD
);

/*
update RFT_XLS_POC_RELATIONSHIP a
set source_col_id = (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES_COL b
    where a.source_table = b.table_name
      and a.source_col = b.col_name
) 
where exists (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES_COL b
    where a.source_table = b.table_name
      and a.source_col = b.col_name
);
*/

update RFT_XLS_POC_RELATIONSHIP a
set source_col_id = (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES_COL b
    where a.source_table = b.REPOSITORY_TABLE
      and a.source_col = b.REPOSITORY_FIELD
) 
where exists (
    select id as table_id
    from RFT_XLS_POC_ALL_TABLES_COL b
    where a.source_table = b.REPOSITORY_TABLE
      and a.source_col = b.REPOSITORY_FIELD
);

commit;



/*select *
from  RFT_XLS_POC_RELATIONSHIP*/

-- select * from RFT_XLS_POC_RELATIONSHIP 

-- end of script for relationship
------------------------------------------------------

/*
select *
from rft_xls_metadata_smallest_pair_cd
where element_cd_smallest like 'D%'

commit;

select element_cd
from rft_xls_metadata_det a
where source_name = 'ONCDM'
     and obiee in ('1','2','5')
group by element_cd
having count(*) > 1

select *
from rft_xls_metadata_det a
--where element_cd like '%###%'
--where element_cd in ('O_1_1000')
where element_cd in ('D_3_5','ZZ_09_###')
    and source_name = 'ONCDM'
    and obiee in ('1','2','5')
where source_name = 'ONCDM'
     and obiee in ('1','2','5')
   --and element_cd = 'A_1_15'
group by element_cd
having count(*) > 1
where orig_element_cd <> element_cd


*/

-- removed by NKL 20260128 as pairing no longer needed
/*
-- update all the sort_key to smallest element_cd for pairing
update rft_xls_metadata_det a
set sort_key = (
    select b.sort_key
    from rft_xls_metadata_smallest_pair_cd b
    where trim(a.pairing) = trim(b.pairing)
       and trim(a.pairing) <> '-'
       and a.pairing is not null 
)
where exists (
    select b.pairing
    from rft_xls_metadata_smallest_pair_cd b
    where trim(a.pairing) = trim(b.pairing)
       and trim(a.pairing) <> '-'
       and a.pairing is not null 
);
*/
-- end of removal

-- added by NKL 20260122 to synchronize sort_key with Wan Keong's method
update rft_xls_metadata_det a
set sort_key = TO_NUMBER(SUBSTR(element_cd, INSTR(element_cd, '_', 1, 2)+1)) 
WHERE source_name = 'ONCDM' 
      AND dlwb IN (1, 2, 3) 
      and sort_key is null;

-- end of addition

commit;


-- not required anymore as sort_key is integer now
/*update rft_xls_metadata_det a
set sort_key = udf_gen_element_cd(sort_key, 5, 10);*/


--commit;

/*
create table rft_xls_metadata_det as
select *
from rft_xls_metadata_det2;

drop table rft_xls_metadata_det2 purge;

create table rft_xls_metadata_det2 as
select a.*, element_cd as orig_element_cd
from rft_xls_metadata_det a;


select *
from rft_xls_metadata_det
where element_cd <> orig_element_cd


*/
--removed by NKL 20260128 as pairing no longer required

--drop table rft_xls_metadata_pairing purge;
--end of removal

/*
create table rft_xls_metadata_pairing as
select distinct pairing, 
       listagg (repository_source, ',') 
       within group(order by obiee, repository_source || ',' || repository_table || ',' || repository_field) 
       over (partition by pairing) repository_source,
       listagg (repository_table, ',') 
       within group(order by obiee, repository_source || ',' || repository_table || ',' || repository_field) 
       over (partition by pairing) repository_table,
       listagg (repository_field, ',') 
       within group(order by obiee, repository_source || ',' || repository_table || ',' || repository_field) 
       over (partition by pairing) repository_field
from (
     select distinct pairing, source_name, obiee, repository_source, 
            nvl(repository_table,' ') as repository_table, 
            nvl(repository_field,' ') as repository_field
     from rft_xls_metadata_det
     where nvl(trim(repository_table),'-') <> '-'
       and nvl(trim(repository_field),'-') <> '-'
) 
where pairing is not null and trim(pairing) <> '-'
   and source_name = 'ONCDM'
   and obiee in ('1','2','4','5');
*/
-- removed by NKL on 20260128 as pairing no longer required
/*
create table rft_xls_metadata_pairing as
select distinct pairing, 
       listagg (repository_source, ',') 
       --within group(order by dlwb, repository_source || ',' || repository_table || ',' || repository_field) 
       within group(order by repository_source || ',' || repository_table || ',' || repository_field) 
       over (partition by pairing) repository_source,
       listagg (repository_table, ',') 
       --within group(order by dlwb, repository_source || ',' || repository_table || ',' || repository_field) 
       within group(order by repository_source || ',' || repository_table || ',' || repository_field) 
       over (partition by pairing) repository_table,
       listagg (repository_field, ',') 
       --within group(order by dlwb, repository_source || ',' || repository_table || ',' || repository_field) 
       within group(order by repository_source || ',' || repository_table || ',' || repository_field) 
       over (partition by pairing) repository_field
from (
     select distinct pairing, source_name, --obiee, 
            --dlwb,
            repository_source, 
            nvl(repository_table,' ') as repository_table, 
            nvl(repository_field,' ') as repository_field
     from rft_xls_metadata_det
     where nvl(trim(repository_table),'-') <> '-'
       and nvl(trim(repository_field),'-') <> '-'
       -- added by NKL on 20260126
       and source_name = 'ONCDM'
       and dlwb in ('1','2','3')
       and pairing is not null
       and trim(pairing) <> '-'
       -- end of addition
) 
--where pairing is not null and trim(pairing) <> '-'
--   and source_name = 'ONCDM'
--   and dlwb in ('1','2','3')
;
*/
-- end of removal
   
/*
update rft_xls_metadata_det
set repository_source = (
       select repository_source
       from rft_xls_metadata_pairing
       where rft_xls_metadata_pairing.pairing = rft_xls_metadata_det.pairing
    ),
    repository_table = (
       select repository_table
       from rft_xls_metadata_pairing
       where rft_xls_metadata_pairing.pairing = rft_xls_metadata_det.pairing
    ),
    repository_field = (
       select repository_field
       from rft_xls_metadata_pairing
       where rft_xls_metadata_pairing.pairing = rft_xls_metadata_det.pairing
    )
where exists (
    select pairing
    from rft_xls_metadata_pairing
    where rft_xls_metadata_pairing.pairing = rft_xls_metadata_det.pairing
       and obiee in ('1','2','5')
       and source_name = 'ONCDM'
);
*/

-- removed by NKL 20260128 as pairing no longer required
/*
alter table rft_xls_metadata_det
modify  REPOSITORY_SOURCE varchar2(1000);

alter table rft_xls_metadata_det
modify REPOSITORY_FIELD varchar2(1000);

update rft_xls_metadata_det
set repository_source = (
       select repository_source
       from rft_xls_metadata_pairing
       where rft_xls_metadata_pairing.pairing = rft_xls_metadata_det.pairing
    ),
    repository_table = (
       select repository_table
       from rft_xls_metadata_pairing
       where rft_xls_metadata_pairing.pairing = rft_xls_metadata_det.pairing
    ),
    repository_field = (
       select repository_field
       from rft_xls_metadata_pairing
       where rft_xls_metadata_pairing.pairing = rft_xls_metadata_det.pairing
    )
where exists (
    select pairing
    from rft_xls_metadata_pairing
    where rft_xls_metadata_pairing.pairing = rft_xls_metadata_det.pairing
       and dlwb in ('1','2','3')
       and source_name = 'ONCDM'
);

commit;
*/
-- end of removal


/*
update rft_xls_metadata_det
set element_cd = case when pairing is not null and trim(pairing) <> '-'
                 then pairing
                 else element_cd
                 end;

commit;*/

/*
update rft_xls_metadata_det
set business_logic = replace(replace(business_logic,'[',''''),']',''''),
    technical_logic = replace(replace(technical_logic,'[',''''),']','''');

commit;

update rft_xls_metadata_det
set business_logic = replace(business_logic,'blank''''','blank'),
    technical_logic = replace(technical_logic,'blank''''','blank');

commit;
*/
/*
delete from rft_xls_metadata_det
where s_no > 20000;

delete from rft_xls_metadata_det
where s_no is null;

commit;

update rft_xls_metadata_det
set master_code_list = 0, relationship_ind = 'N'
where source_name = 'ONCDM' and  element_cd in ('ZZ_1_58','ZZ_1_59');
commit;*/

-- update sub_domain_cd to number order format string
/*
UPDATE rft_xls_metadata_det
SET sub_domain_cd = udf_gen_subdomain_cd(sub_domain_cd, 2);

COMMIT;

-- update element_cd to number order format string
UPDATE rft_xls_metadata_det
SET element_cd = udf_gen_element_cd(element_cd, 2, 3);
COMMIT;

UPDATE rft_xls_metadata_det
SET link_key = udf_gen_concat_subdomain_cd(link_key, 2)
where trim(link_key) not in ('-','Need','N', 'WIP', 'ZZ_xx') and link_key is not null;
COMMIT;

-- if element_cd_link is with pairing, set it to smallest pairing code
update rft_xls_metadata_det a
set element_cd_link = (
    select b.element_cd_smallest
    from rft_xls_metadata_smallest_pair_cd b
    where trim(a.element_cd_link) = trim(b.pairing)
       and trim(a.pairing) <> '-'
       and a.pairing is not null 
)
where exists (
    select b.element_cd_smallest
    from rft_xls_metadata_smallest_pair_cd b
    where trim(a.element_cd_link) = trim(b.pairing)
       and trim(a.pairing) <> '-'
       and a.pairing is not null 
);

commit;

UPDATE rft_xls_metadata_det
SET element_cd_link = udf_gen_element_cd(element_cd_link, 2, 3)
where trim(element_cd_link) not in ('-','Not available in EDW','WIP') and element_cd_link is not null;
COMMIT;

*/

/*
select *
from  rft_xls_metadata_det
where element_cd <> orig_element_cd
    and source_name = 'ONCDM'
*/
-------------------------------------------------------------------------------------------
/*
-- update domain_sort_key or sub_domain_sort_key if empty
update rft_xls_metadata_det a
set domain_sort_key = (
    select  min(domain_sort_key) as domain_sort_key
    from saybeetan.rft_dai_domain_code b
    where b.domain_cd = a.domain_cd
        and b.sub_domain_cd = a.sub_domain_cd
) 
where a.domain_sort_key is null
    and a.source_name = 'ONCDM'
    and a.obiee in (1,2,5);
*/

-- update domain_sort_key or sub_domain_sort_key if empty
update rft_xls_metadata_det a
set domain_sort_key = (
    select  min(domain_sort_key) as domain_sort_key
    from saybeetan.rft_dai_domain_code b
    where b.domain_cd = a.domain_cd
        and b.sub_domain_cd = a.sub_domain_cd
) 
where a.domain_sort_key is null
    and a.source_name = 'ONCDM'
    and a.dlwb in (1,2,3);
commit;

/*
update rft_xls_metadata_det a
set domain_sort_key = (
    select  min(domain_sort_key) as domain_sort_key
    from saybeetan.rft_dai_domain_code b
    where b.domain_cd = a.domain_cd
) 
where a.domain_sort_key is null
    and a.source_name = 'ONCDM'
    and a.obiee in (1,2,5);
*/

update rft_xls_metadata_det a
set domain_sort_key = (
    select  min(domain_sort_key) as domain_sort_key
    from saybeetan.rft_dai_domain_code b
    where b.domain_cd = a.domain_cd
) 
where a.domain_sort_key is null
    and a.source_name = 'ONCDM'
    and a.dlwb in (1,2,3);
    
commit;

/*
update rft_xls_metadata_det a
set domain_sort_key = 9999
where a.domain_sort_key is null
    and a.source_name = 'ONCDM'
    and a.obiee in (1,2,5);
*/

update rft_xls_metadata_det a
set domain_sort_key = 9999
where a.domain_sort_key is null
    and a.source_name = 'ONCDM'
    and a.dlwb in (1,2,3);
    
commit;

/*
update rft_xls_metadata_det a
set sub_domain_sort_key = (
    select  min(sub_domain_sort_key) as domain_sort_key
    from saybeetan.rft_dai_domain_code b
    where b.sub_domain_cd = a.sub_domain_cd
) 
where a.sub_domain_sort_key is null
    and a.source_name = 'ONCDM'
    and a.obiee in (1,2,5);
*/
update rft_xls_metadata_det a
set sub_domain_sort_key = (
    select  min(sub_domain_sort_key) as domain_sort_key
    from saybeetan.rft_dai_domain_code b
    where b.sub_domain_cd = a.sub_domain_cd
) 
where a.sub_domain_sort_key is null
    and a.source_name = 'ONCDM'
    and a.dlwb in (1,2,3);
    
commit;

/*
update rft_xls_metadata_det a
set sub_domain_sort_key = 9999
where a.sub_domain_sort_key is null
    and a.source_name = 'ONCDM'
    and a.obiee in (1,2,5);
*/

update rft_xls_metadata_det a
set sub_domain_sort_key = 9999
where a.sub_domain_sort_key is null
    and a.source_name = 'ONCDM'
    and a.dlwb in (1,2,3);
    
commit;


/*
select *
from rft_xls_poc_domain_table
order by domain_id;*/



/*
select *
from rft_xls_poc_sub_domain_table
order by udf_gen_sub_domain_cd(sub_domain_id, 5);*/

/*
UPDATE rft_xls_metadata_det a
SET a.domain_sort_key = (SELECT distinct b.domain_sort_key FROM SAYBEETAN.RFT_DAI_DOMAIN_CODE b WHERE a.domain_cd = b.domain_cd),
a.sub_domain_sort_key = (SELECT b.sub_domain_sort_key FROM SAYBEETAN.RFT_DAI_DOMAIN_CODE b WHERE a.sub_domain_cd = b.sub_domain_cd)
WHERE source_name IN ('ONCDM') AND obiee IN ('1', '2', '5');
*/
 
MERGE INTO rft_xls_metadata_det a
USING (   
    select a.s_no, a.domain_cd, a.sub_domain_cd, a.domain as excel_domain, b.domain, a.sub_domain as excel_sub_domain, b.sub_domain, 
           a.domain_desc as excel_domain_desc, b.domain_desc, a.sub_domain_desc as excel_sub_domain_desc, b.sub_domain_desc, 
           a.domain_sort_key as excel_domain_sort_key, b.domain_sort_key, a.sub_domain_sort_key as excel_sub_domain_sort_key, b.sub_domain_sort_key
    FROM rft_xls_metadata_det a inner JOIN saybeetan.rft_dai_domain_code b ON a.SUB_DOMAIN_CD = b.SUB_DOMAIN_CD
    where nvl(a.domain,' ') <>  nvl(b.domain,' ') or nvl(a.sub_domain, ' ') <> nvl(b.sub_domain, ' ')
        or  dbms_lob.compare(nvl(a.domain_desc,' '), nvl(b.domain_desc, ' ')) <> 0
        or dbms_lob.compare(nvl(a.sub_domain_desc,' '), nvl(b.sub_domain_desc, ' ')) <> 0 
        or nvl(a.domain_sort_key, 99999999) <> nvl(b.domain_sort_key, 99999999)
        or nvl(a.sub_domain_sort_key, 99999999) <> nvl(b.sub_domain_sort_key, 99999999)
    order by a.s_no 
) b
ON (a.s_no = b.s_no and a.domain_cd = b.domain_cd and a.sub_domain_cd = b.sub_domain_cd)
WHEN MATCHED THEN
    UPDATE SET a.domain = b.domain,
               a.sub_domain = b.sub_domain,
               a.domain_desc = b.domain_desc,
               a.sub_domain_desc = b.sub_domain_desc,
               a.domain_sort_key = b.domain_sort_key,
               a.sub_domain_sort_key = b.sub_domain_sort_key;
               
commit;

-- check that source_schema and source_field are been cleared. If there's any not cleared, maybe write script to clear source_schema, source_table, source_field
select source_schema, source_table, source_field, element_cd, biz_element_name, a.*
from rft_xls_metadata_det a
where (length(trim(replace(nvl(source_schema,''),'-','')))>0 or length(trim(replace(nvl(source_field,''),'-','')))>0) and source_name = 'ONCDM' and dlwb in ('1','2','3')
    -- remember to remove below statement after all tables have been loaded
    --and domain_cd in ('G','E','ZZ','D','F','M','A','B')
    ; 

drop table rft_xls_poc_element_table purge;

/*
create table rft_xls_poc_element_table as
select trim(a.element_cd) as data_element_id, 
       case 
       when a.biz_element_name is not null then trim(a.biz_element_name)
       when trim(a.link_key) in ('Need','WIP') then trim(a.biz_element_name) || '(WIP)'
       else 'WIP' 
       end as name,
       '<a href=''javascript:void(0);'' onclick=''activateNode(' || chr(38) || 'quot;' || trim(a.element_cd) || chr(38)
       || 'quot;)''>' || case 
                         when a.biz_element_name is not null then trim(a.biz_element_name)
                         else 'WIP' 
                         end || '</a>' as data_element_name,
       case 
       when a.biz_element_name is not null then trim(a.biz_element_name)
       else 'WIP' 
       end as text,
       'data_element' as type, 
       /*case 
       when data_type is not null and data_type <> '-' then trim(data_type)
       when column_name like '%KEY' then 'Number'
       when column_name like '%DATE' then 'Date'
       when column_name like '%TIME' then 'Time'
       else 'Text' 
       end as data_type,*/
 /*      trim(a.data_type) as data_type,
       case when a.obiee in ('1')
            then 'Yes'
            else 'No'
       end as frontend_obiee,
       trim(a.sub_domain_cd) as parent_id,
       trim(a.domain_cd) as grandparent_id,
       case
       when a.business_desc is not null then dbms_lob.substr(replace(replace(trim(a.business_desc),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>'), 32767) 
       else ''
       --else replace(replace(trim(dbms_lob.substr(a.sub_domain_desc,32767)),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>') 
       end as business_description,
       replace(replace(trim(a.business_logic),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>')  as business_logic,
       case lower(trim(a.element_cd_status))
       when 'deprecated' then 'Yes'
       else 'No'
       end as deprecated,
       trim(a.element_cd_status) as element_cd_status,
       case trim(a.link_key)
          when '-'
          then ''
          when 'WIP'
          then ''
          when 'Need'
          then ''
          else trim(a.link_key)
       end  as active_element_key,
       rl.ref_link_json as reference_link_json,
       trim(a.element_cd_link) as active_element_link,
       replace(replace(trim(a.special_note),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>')  as special_note,
       case trim(a.obiee)
       when '1' then 1
       else 0
       end as applicable_obiee,
       case trim(a.applicable_ttsh)
       when '1' then 1
       else 0
       end as applicable_ttsh,
       case trim(a.applicable_ktph)
       when '1' then 1
       else 0
       end as applicable_ktph,
       case trim(a.applicable_imh)
       when '1' then 1
       else 0
       end as applicable_imh,
       case trim(a.applicable_whc)
       when '1' then 1
       else 0
       end as applicable_whc,
       case trim(a.applicable_nhgp)
       when '1' then 1
       else 0
       end as applicable_nhgp,
       trim(a.master_code_list) as master_code_list,
       case
         when trim(a.master_code_list) = '1' 
         then case when trim(b.lookup_table) = '-' or b.lookup_table is null
                   then TRIM(mc.master_code_table_name)     --20240408 added TRIM 
                   else b.lookup_table
              end
       else '-'
       end as lookup_element_cd,
       trim(a.vocabulary) as vocabulary,
       trim(a.classification) as classification,
       trim(a.data_currency) as data_currency,
       trim(a.released_version) as released_version,
       trim(a.created_by) as created_by,
       to_char(a.created_date,'DD-Mon-YYYY') as created_date,
       trim(case when a.last_update_date is null 
                 then a.created_by
                 else a.last_updated_by
            end) as updated_by,
       to_char(nvl(a.last_update_date, a.created_date), 'DD-Mon-YYYY') as updated_date,
       trim(a.repository_source) as repository_source,
       trim(a.repository_table) as repository_table,
       trim(a.repository_field) as repository_field,
       trim(a.technical_desc) as technical_desc,
       trim(a.tx_type) as transformation_type,
       trim(a.load_type) as load_type,
       trim(a.load_frequency) as load_frequency,
       trim(a.data_type) as data_element_type,
       trim(a.technical_logic) as technical_logic,
       mc.master_code_table_name,
       a.biz_logic_file as biz_logic_attachment,
       regexp_replace(a.source_ref,'[,]+[ ]*','<br/>') as source_ref,
       CLASSIFICATION_EXCEPTION,
       CLASSIFICATION_EXCEPTION_ATTACHED
from rft_xls_metadata_det a
left join RFT_XLS_POC_RELATIONSHIP b
    on a.element_cd = b.element_cd
left join (select distinct * from rft_xls_metadata_master_code) mc
    on trim(upper(a.element_cd)) = trim(upper(mc.element_cd))
left join rft_xls_poc_ref_link_json rl
    on a.element_cd = rl.element_cd
where trim(a.source_name) in ('ONCDM')
    and obiee in ('1','2','5')
order by a.domain_sort_key, a.sub_domain_sort_key, a.sort_key, a.domain_cd, a.sub_domain_cd, a.element_cd;
*/

-- add in a.domain_sort_key, a.sub_domain_sort_key, a.sort_key, a.domain_cd, a.sub_domain_cd, a.element_cd as update will mess up the order of the table
-- change the logic for master code table. If source_table is not empty, concatenate lookup_table with '_' + source_field to determine mastercode file name
-- more comments from NKL 20260203
-- if physical_relationship is DIM_CODESET.CODESET_KEY and source_table = 'EPIC_ZC_ADM_CATEGORY, EPIC_ZC_ADM_SOURCE' 
-- will populate lookup_element_cd with 'DIM_CODESET_EPIC_ZC_ADM_CATEGORY, DIM_CODESET_EPIC_ZC_ADM_SOURCE'
-- added comment by NKL on 20260204
-- Previously, there's an agreement to use fixed size characters for display on webpage when business_logic, business_desc and special_note.
-- are enclosed in <example>xxx   dddd</example>
-- However, due to the shifting size of the left menu due to long element name, eventually no one use it.
-- Instead, they moved those tables to pdf files
-- however the code still remains
-- end of addition
create table rft_xls_poc_element_table as
select 
       -- added by NKL 20260121
       a.domain_sort_key, a.sub_domain_sort_key, a.sort_key, a.domain_cd, a.sub_domain_cd, a.element_cd, 
       -- end of addition
       trim(a.element_cd) as data_element_id, 
       case 
       when a.biz_element_name is not null then trim(a.biz_element_name)
       when trim(a.link_key) in ('Need','WIP') then trim(a.biz_element_name) || '(WIP)'
       else 'WIP' 
       end as name,
       '<a href=''javascript:void(0);'' onclick=''activateNode(' || chr(38) || 'quot;' || trim(a.element_cd) || chr(38)
       || 'quot;)''>' || case 
                         when a.biz_element_name is not null then trim(a.biz_element_name)
                         else 'WIP' 
                         end || '</a>' as data_element_name,
       case 
       when a.biz_element_name is not null then trim(a.biz_element_name)
       else 'WIP' 
       end as text,
       'data_element' as type, 
       /*case 
       when data_type is not null and data_type <> '-' then trim(data_type)
       when column_name like '%KEY' then 'Number'
       when column_name like '%DATE' then 'Date'
       when column_name like '%TIME' then 'Time'
       else 'Text' 
       end as data_type,*/
       trim(a.data_type) as data_type,
       case when a.obiee in ('1')
            then 'Yes'
            else 'No'
       end as frontend_obiee,
       trim(a.sub_domain_cd) as parent_id,
       trim(a.domain_cd) as grandparent_id,
       case
       when a.business_desc is not null then dbms_lob.substr(replace(replace(trim(a.business_desc),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>'), 32767) 
       else ''
       --else replace(replace(trim(dbms_lob.substr(a.sub_domain_desc,32767)),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>') 
       end as business_description,
       replace(replace(trim(a.business_logic),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>')  as business_logic,
       case lower(trim(a.element_cd_status))
       when 'deprecated' then 'Yes'
       else 'No'
       end as deprecated,
       trim(a.element_cd_status) as element_cd_status,
       case trim(a.link_key)
          when '-'
          then ''
          when 'WIP'
          then ''
          when 'Need'
          then ''
          else trim(a.link_key)
       end  as active_element_key,
       rl.ref_link_json as reference_link_json,
       trim(a.element_cd_link) as active_element_link,
       replace(replace(trim(a.special_note),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>')  as special_note,
       case trim(a.obiee)
       when '1' then 1
       else 0
       end as applicable_obiee,
       case trim(a.applicable_ttsh)
       when '1' then 1
       else 0
       end as applicable_ttsh,
       case trim(a.applicable_ktph)
       when '1' then 1
       else 0
       end as applicable_ktph,
       case trim(a.applicable_imh)
       when '1' then 1
       else 0
       end as applicable_imh,
       case trim(a.applicable_whc)
       when '1' then 1
       else 0
       end as applicable_whc,
       case trim(a.applicable_nhgp)
       when '1' then 1
       else 0
       end as applicable_nhgp,
       case trim(a.dlwb)
       when '1' then 1
       when '3' then 1
       else 0
       end as applicable_dlwb_silver,
       trim(a.master_code_list) as master_code_list,
       case
         when trim(a.master_code_list) = '1' 
         then case when trim(b.lookup_table) = '-' or b.lookup_table is null
                   then TRIM(mc.master_code_table_name)     --20240408 added TRIM 
                   else case when length(trim(replace(nvl(a.source_table,''),'-',''))) > 0
                             then nvl(udf_gen_master_code_source_table( a.source_table, b.lookup_table),'')
                             else b.lookup_table
                        end
              end
         else '-'
       end as lookup_element_cd,
       trim(a.vocabulary) as vocabulary,
       trim(a.classification) as classification,
       --trim(a.data_currency) as data_currency,
       -- modified by NKL 20260204
       -- Hardcode Data currency to Two Days late
       'Two Days Late' as data_currency,
       -- end of modification
       trim(a.released_version) as released_version,
       trim(a.created_by) as created_by,
       to_char(a.created_date,'DD-Mon-YYYY') as created_date,
       /*trim(case when a.last_update_date is null 
                 then a.created_by
                 else a.last_updated_by
            end) as updated_by,
       to_char(nvl(a.last_update_date, a.created_date), 'DD-Mon-YYYY') as updated_date,*/
       a.last_updated_by as updated_by,
       to_char(a.last_update_date, 'DD-Mon-YYYY') as updated_date,
       trim(a.repository_source) as repository_source,
       trim(a.repository_table) as repository_table,
       trim(a.repository_field) as repository_field,
       trim(a.technical_desc) as technical_desc,
       trim(a.tx_type) as transformation_type,
       trim(a.load_type) as load_type,
       trim(a.load_frequency) as load_frequency,
       trim(a.data_type) as data_element_type,
       trim(a.technical_logic) as technical_logic,
       mc.master_code_table_name,
       a.biz_logic_file as biz_logic_attachment,
       regexp_replace(a.source_ref,'[,]+[ ]*','<br/>') as source_ref,
       CLASSIFICATION_EXCEPTION,
       CLASSIFICATION_EXCEPTION_ATTACHED,
       case when a.dlwb in ('1','3')
            then 'Yes'
            else 'No'
       end as frontend_dlwb_silver
from rft_xls_metadata_det a
left join RFT_XLS_POC_RELATIONSHIP b
    on a.element_cd = b.element_cd
left join (select distinct * from rft_xls_metadata_master_code) mc
    on trim(upper(a.element_cd)) = trim(upper(mc.element_cd))
left join rft_xls_poc_ref_link_json rl
    on a.element_cd = rl.element_cd
where trim(a.source_name) in ('ONCDM')
    and dlwb in ('1','2','3')
order by a.domain_sort_key, a.sub_domain_sort_key, a.sort_key, a.domain_cd, a.sub_domain_cd, a.element_cd;

drop table rft_xls_poc_sub_domain_table purge;

/*
-- key in quot when prompt for quot:
create table rft_xls_poc_sub_domain_table as
select *
from 
(
    select trim(a.sub_domain_cd) as sub_domain_id, 
       trim(a.sub_domain) as sub_domain_name, 
       '<a href=''javascript:void(0);'' onclick=''activateNode(' || chr(38) || 'quot;' || trim(a.sub_domain_cd) || 
       chr(38) || 'quot;)''>' || trim(a.sub_domain) || '</a>' as sub_domain_name_link,
       trim(a.sub_domain) as text, 
       'sub_domain' as type, 
       'sub_domain' as data_type, 
       trim(a.domain_cd) as parent_id, 
       trim(a.load_frequency) as load_frequency, 
       replace(replace(trim(dbms_lob.substr(a.sub_domain_desc,32767)),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>') as business_description, 
       trim(a.classification) as classification, 
       trim(f.created_by) as created_by, 
       --to_char(b.created_date,'DD-Mon-YYYY') as created_date, 
       to_char(f.created_date,'DD-Mon-YYYY') as created_date,
       trim(case when f.last_update_date is null 
                 then f.created_by
                 when f.last_updated_by is null
                 then f.created_by
                 when trim(f.last_updated_by) = '-'
                 then f.created_by
                 else f.last_updated_by
            end) as updated_by,
       --to_char(nvl(a.last_update_date, a.created_date), 'DD-Mon-YYYY') as updated_date,
       '<a href=''javascript(void(0);'' onclick=''activateNode(' || chr(38) || 'quot;' || trim(a.sub_domain_cd) || chr(38) || 
       'quot;)''>' || trim(a.sub_domain) || '</a>' as data_element_name_link,
       --to_char(nvl(c.last_update_date, b.created_date), 'DD-Mon-YYYY') as updated_date, 
       to_char(nvl(f.last_update_date, f.created_date), 'DD-Mon-YYYY') as updated_date, 
       trim(a.data_type) as data_element_type,
       row_number() over (partition by a.domain_cd, a.sub_domain_cd
                          order by case dbms_lob.substr(a.sub_domain_desc,32767)
                                   when '-' then 'zzzzzzzzzzzzzzz'
                                   else dbms_lob.substr(a.sub_domain_desc,32767)
                                   end,
                                   case a.load_frequency
                                   when '-' then 'zzzzzzzzzzzzzzz'
                                   else a.load_frequency
                                   end,
                                   sub_domain_attached ) as rnum,
       min(a.domain_sort_key) as domain_sort_key,
       min(a.sub_domain_sort_key) as sub_domain_sort_key,
       sub_domain_attached as biz_logic_attachment
    from rft_xls_metadata_det a
    left join (
        select *
        from (
            select domain_cd, sub_domain_cd, created_by, created_date, row_number() over ( partition by domain_cd, sub_domain_cd
                                                                                           order by created_date asc) rnum
            from rft_xls_metadata_det
            where obiee in ('1', '2','5')
        )
        where rnum = 1
    ) b -- earliest create date
        on a.domain_cd = b.domain_cd
        and a.sub_domain_cd = b.sub_domain_cd
    left join (
        select *
        from (
            select domain_cd, sub_domain_cd, created_by, created_date, last_updated_by, last_update_date, row_number() over ( partition by domain_cd, sub_domain_cd
                                                                                                    order by case when last_update_date is null then to_date('00010101','YYYYMMDD')
                                                                                                    else last_update_date
                                                                                                    end desc) rnum
            from rft_xls_metadata_det
            where obiee in ('1', '2','5')
        )
        where rnum = 1
    ) c -- latest update date
        on a.domain_cd = b.domain_cd
        and a.sub_domain_cd = b.sub_domain_cd
    inner join ( 
         select domain_cd, sub_domain_cd, 
                min(created_date) as created_date, 
                max(last_update_date) as last_update_date,
                max(created_by) as created_by, 
                max(last_updated_by) as last_updated_by
         from rft_xls_metadata_det
         where trim(source_name) in ('ONCDM')
            and obiee in ('1','2','5')
         group by domain_cd, sub_domain_cd
    ) f
        on a.domain_cd = f.domain_cd
        and a.sub_domain_cd = f.sub_domain_cd
    where trim(a.source_name) in ('ONCDM')
          and obiee in ('1','2','5')
    group by a.sub_domain_cd, a.sub_domain, 
       a.sub_domain, a.domain_cd, a.load_frequency, a.data_type, 
       dbms_lob.substr(a.sub_domain_desc,32767), a.classification, f.created_date, 
       f.last_update_date,
       a.obiee,
       f.created_by,
       f.last_updated_by,
       sub_domain_attached
    order by a.domain_cd, a.sub_domain_cd
) d
where d.rnum = 1
order by d.domain_sort_key, d.sub_domain_sort_key, d.parent_id, d.sub_domain_id;
*/
-- key in quot when prompt for quot:
create table rft_xls_poc_sub_domain_table as
select *
from 
(
    select trim(a.sub_domain_cd) as sub_domain_id, 
       trim(a.sub_domain) as sub_domain_name, 
       '<a href=''javascript:void(0);'' onclick=''activateNode(' || chr(38) || 'quot;' || trim(a.sub_domain_cd) || 
       chr(38) || 'quot;)''>' || trim(a.sub_domain) || '</a>' as sub_domain_name_link,
       trim(a.sub_domain) as text, 
       'sub_domain' as type, 
       'sub_domain' as data_type, 
       trim(a.domain_cd) as parent_id, 
       trim(a.load_frequency) as load_frequency, 
       replace(replace(trim(dbms_lob.substr(a.sub_domain_desc,32767)),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>') as business_description, 
       trim(a.classification) as classification, 
       trim(f.created_by) as created_by, 
       --to_char(b.created_date,'DD-Mon-YYYY') as created_date, 
       to_char(f.created_date,'DD-Mon-YYYY') as created_date,
       /*trim(case when f.last_update_date is null 
                 then f.created_by
                 when f.last_updated_by is null
                 then f.created_by
                 when trim(f.last_updated_by) = '-'
                 then f.created_by
                 else f.last_updated_by
            end) as updated_by,*/
       f.last_updated_by as updated_by,
       --to_char(nvl(a.last_update_date, a.created_date), 'DD-Mon-YYYY') as updated_date,
       '<a href=''javascript(void(0);'' onclick=''activateNode(' || chr(38) || 'quot;' || trim(a.sub_domain_cd) || chr(38) || 
       'quot;)''>' || trim(a.sub_domain) || '</a>' as data_element_name_link,
       --to_char(nvl(c.last_update_date, b.created_date), 'DD-Mon-YYYY') as updated_date, 
       --to_char(nvl(f.last_update_date, f.created_date), 'DD-Mon-YYYY') as updated_date, 
       to_char(f.last_update_date,'DD-Mon-YYYY') as updated_date,
       trim(a.data_type) as data_element_type,
       row_number() over (partition by a.domain_cd, a.sub_domain_cd
                          order by case dbms_lob.substr(a.sub_domain_desc,32767)
                                   when '-' then 'zzzzzzzzzzzzzzz'
                                   else dbms_lob.substr(a.sub_domain_desc,32767)
                                   end,
                                   case a.load_frequency
                                   when '-' then 'zzzzzzzzzzzzzzz'
                                   else a.load_frequency
                                   end,
                                   sub_domain_attached ) as rnum,
       min(a.domain_sort_key) as domain_sort_key,
       min(a.sub_domain_sort_key) as sub_domain_sort_key,
       sub_domain_attached as biz_logic_attachment
    from rft_xls_metadata_det a
    -- below is commented out by NKL on 20260126 as table b and c are no longer in use
    /*left join (
        select *
        from (
            select domain_cd, sub_domain_cd, created_by, created_date, row_number() over ( partition by domain_cd, sub_domain_cd
                                                                                           order by created_date asc) rnum
            from rft_xls_metadata_det
            where dlwb in ('1', '2','3')
        )
        where rnum = 1
    ) b -- earliest create date
        on a.domain_cd = b.domain_cd
        and a.sub_domain_cd = b.sub_domain_cd
    left join (
        select *
        from (
            select domain_cd, sub_domain_cd, created_by, created_date, last_updated_by, last_update_date, row_number() over ( partition by domain_cd, sub_domain_cd
                                                                                                    order by case when last_update_date is null then to_date('00010101','YYYYMMDD')
                                                                                                    else last_update_date
                                                                                                    end desc) rnum
            from rft_xls_metadata_det
            where dlwb in ('1', '2','3')
        )
        where rnum = 1
    ) c -- latest update date
        --on a.domain_cd = b.domain_cd
        --and a.sub_domain_cd = b.sub_domain_cd
        on a.domain_cd = c.domain_cd
        and a.sub_domain_cd = c.sub_domain_cd*/
    inner join ( 
         select domain_cd, sub_domain_cd, 
                min(created_date) as created_date, 
                max(last_update_date) as last_update_date,
                max(created_by) as created_by, 
                max(last_updated_by) as last_updated_by
         from rft_xls_metadata_det
         where trim(source_name) in ('ONCDM')
            and dlwb in ('1','2','3')
         group by domain_cd, sub_domain_cd
    ) f
        on a.domain_cd = f.domain_cd
        and a.sub_domain_cd = f.sub_domain_cd
    where trim(a.source_name) in ('ONCDM')
          and dlwb in ('1','2','3')
    group by a.sub_domain_cd, a.sub_domain, 
       a.sub_domain, a.domain_cd, a.load_frequency, a.data_type, 
       dbms_lob.substr(a.sub_domain_desc,32767), a.classification, f.created_date, 
       f.last_update_date,
       a.obiee,
       f.created_by,
       f.last_updated_by,
       sub_domain_attached
    order by a.domain_cd, a.sub_domain_cd
) d
where d.rnum = 1
order by d.domain_sort_key, d.sub_domain_sort_key, d.parent_id, d.sub_domain_id;


drop table rft_xls_poc_domain_table purge;

/*
create table rft_xls_poc_domain_table as
select *
from 
(
    select trim(a.domain_cd) as domain_id, 
       trim(a.domain) as domain_name, 
       trim(a.domain) as text, 
       'domain' as type,
       'domain' as data_type, /*business_desc as business_description,*/
 /*      replace(replace(dbms_lob.substr(a.domain_desc,32767),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>') as business_description, 
       trim(a.classification) as classification,
       --trim(b.created_by) as created_by, 
       trim(f.created_by) as created_by,
       --to_char(b.created_date,'DD-Mon-YYYY') as created_date, 
       to_char(f.created_date,'DD-Mon-YYYY') as created_date, 
       /*trim(case when c.last_update_date is null
                 then b.created_by
                 else c.last_updated_by
            end
            ) as updated_by, 
       */
 /*      trim(case when f.last_update_date is null 
                 then f.created_by
                 when f.last_updated_by is null
                 then f.created_by
                 when trim(f.last_updated_by) = '-'
                 then f.created_by
                 else f.last_updated_by
            end) as updated_by,
       --to_char(nvl(c.last_update_date,b.created_date),'DD-Mon-YYYY') as update_date,
       to_char(nvl(f.last_update_date,f.created_date),'DD-Mon-YYYY') as update_date,
       row_number() over ( partition by a.domain_cd
                         order by case 
                                  when trim(dbms_lob.substr(a.domain_desc,32767)) = '-' then 'zzzzzzzzzzzzzz'
                                  else dbms_lob.substr(a.domain_desc,32767)
                                  end,
                                  domain_attached 
                            ) as rnum,
       min(a.domain_sort_key) as domain_sort_key, domain_attached as biz_logic_attachment,
       nvl(e.cnt, 0) as elements_count
       --domain_desc, sub_domain_desc 
    from rft_xls_metadata_det a
    left join (
        select *
        from (
            select domain_cd, created_by, created_date, row_number() over ( partition by domain_cd
                                                                            order by created_date asc) rnum
            from rft_xls_metadata_det
            where obiee in ('1', '2','5')
        )
        where rnum = 1
    ) b -- earliest created date
        on a.domain_cd = b.domain_cd
    left join (
        select *
        from (
            select domain_cd, created_by, created_date, last_updated_by, last_update_date, row_number() over ( partition by domain_cd
                                                                                     order by case when last_update_date is null then to_date('00010101','YYYYMMDD')
                                                                                                   else last_update_date
                                                                                                   end desc) rnum
            from rft_xls_metadata_det
            where obiee in ('1', '2','5')
        )
        where rnum = 1
    ) c -- latest update date
        on a.domain_cd = c.domain_cd
    left join (
        select grandparent_id, count(1) as cnt
        from rft_xls_poc_element_table
        group by grandparent_id     
    ) e
        on trim(e.grandparent_id) = trim(a.domain_cd)
    inner join ( 
         select domain_cd, 
                min(created_date) as created_date, 
                max(last_update_date) as last_update_date,
                max(created_by) as created_by, 
                max(last_updated_by) as last_updated_by
         from rft_xls_metadata_det
         where trim(source_name) in ('ONCDM')
            and obiee in ('1','2','5')
         group by domain_cd
    ) f
        on a.domain_cd = f.domain_cd
    where trim(a.source_name) in ('ONCDM')
       and obiee in ('1','2','5')
       -- and created_by is not null
    group by a.domain_cd, a.domain, a.classification,
             f.created_date, f.last_update_date, 
             dbms_lob.substr(a.domain_desc,32767),        
             domain_attached, nvl(e.cnt,0),
             f.created_by, f.last_updated_by
        /*business_desc, domain_desc, sub_domain_desc */ 
/*    order by a.domain_cd
    ) d
where d.rnum = 1
order by domain_sort_key, domain_id;
*/

-- commented by NKL on 20260205
-- why is the script for getting domain description etc so complicated
-- originally there is no saybeetan.rft_dai_domain_code table but 1 single file that is about the same format as saybeetan.rft_xls_metadata_det
-- and in the excel file, some domain_description might be null or '-'
-- thus add in the code to get the first record with domain_description filled in, prioritising those with domain_attached 
-- 
-- all the complicated codes is to handle dirty data in the beginning
-- end of comment

create table rft_xls_poc_domain_table as
select *
from 
(
    select trim(a.domain_cd) as domain_id, 
       trim(a.domain) as domain_name, 
       trim(a.domain) as text, 
       'domain' as type,
       'domain' as data_type, /*business_desc as business_description,*/
       replace(replace(dbms_lob.substr(a.domain_desc,32767),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>') as business_description, 
       trim(a.classification) as classification,
       --trim(b.created_by) as created_by, 
       trim(f.created_by) as created_by,
       --to_char(b.created_date,'DD-Mon-YYYY') as created_date, 
       to_char(f.created_date,'DD-Mon-YYYY') as created_date, 
       /*trim(case when c.last_update_date is null
                 then b.created_by
                 else c.last_updated_by
            end
            ) as updated_by, 
       */
       /*trim(case when f.last_update_date is null 
                 then f.created_by
                 when f.last_updated_by is null
                 then f.created_by
                 when trim(f.last_updated_by) = '-'
                 then f.created_by
                 else f.last_updated_by
            end) as updated_by,*/
       f.last_updated_by as updated_by,
       --to_char(nvl(c.last_update_date,b.created_date),'DD-Mon-YYYY') as update_date,
       --to_char(nvl(f.last_update_date,f.created_date),'DD-Mon-YYYY') as update_date,
       to_char(f.last_update_date,'DD-Mon-YYYY') as update_date,
       row_number() over ( partition by a.domain_cd
                         order by case 
                                  when trim(dbms_lob.substr(a.domain_desc,32767)) = '-' then 'zzzzzzzzzzzzzz'
                                  else dbms_lob.substr(a.domain_desc,32767)
                                  end,
                                  domain_attached 
                            ) as rnum,
       min(a.domain_sort_key) as domain_sort_key, domain_attached as biz_logic_attachment,
       nvl(e.cnt, 0) as elements_count
       --domain_desc, sub_domain_desc 
    from rft_xls_metadata_det a
    left join (
        select *
        from (
            select domain_cd, created_by, created_date, row_number() over ( partition by domain_cd
                                                                            order by created_date asc) rnum
            from rft_xls_metadata_det
            where dlwb in ('1', '2','3')
        )
        where rnum = 1
    ) b -- earliest created date
        on a.domain_cd = b.domain_cd
    left join (
        select *
        from (
            select domain_cd, created_by, created_date, last_updated_by, last_update_date, row_number() over ( partition by domain_cd
                                                                                     order by case when last_update_date is null then to_date('00010101','YYYYMMDD')
                                                                                                   else last_update_date
                                                                                                   end desc) rnum
            from rft_xls_metadata_det
            where dlwb in ('1', '2','3')
        )
        where rnum = 1
    ) c -- latest update date
        on a.domain_cd = c.domain_cd
    left join (
        select grandparent_id, count(1) as cnt
        from rft_xls_poc_element_table
        group by grandparent_id     
    ) e
        on trim(e.grandparent_id) = trim(a.domain_cd)
    inner join ( 
         select domain_cd, 
                min(created_date) as created_date, 
                max(last_update_date) as last_update_date,
                max(created_by) as created_by, 
                max(last_updated_by) as last_updated_by
         from rft_xls_metadata_det
         where trim(source_name) in ('ONCDM')
            and dlwb in ('1','2','3')
         group by domain_cd
    ) f
        on a.domain_cd = f.domain_cd
    where trim(a.source_name) in ('ONCDM')
       and dlwb in ('1','2','3')
       -- and created_by is not null
    group by a.domain_cd, a.domain, a.classification,
             f.created_date, f.last_update_date, 
             dbms_lob.substr(a.domain_desc,32767),        
             domain_attached, nvl(e.cnt,0),
             f.created_by, f.last_updated_by
        /*business_desc, domain_desc, sub_domain_desc */ 
    order by a.domain_cd
    ) d
where d.rnum = 1
order by domain_sort_key, domain_id;

/*
create table rft_xls_poc_element_table as
select trim(a.element_cd) as data_element_id, 
       case 
       when a.biz_element_name is not null then trim(a.biz_element_name)
       when trim(a.link_key) in ('Need','WIP') then trim(a.biz_element_name) || '(WIP)'
       else 'WIP' 
       end as name,
       '<a href=''javascript:void(0);'' onclick=''activateNode(' || chr(38) || 'quot;' || trim(a.element_cd) || chr(38)
       || 'quot;)''>' || case 
                         when a.biz_element_name is not null then trim(a.biz_element_name)
                         else 'WIP' 
                         end || '</a>' as data_element_name,
       case 
       when a.biz_element_name is not null then trim(a.biz_element_name)
       else 'WIP' 
       end as text,
       'data_element' as type, */
       /*case 
       when data_type is not null and data_type <> '-' then trim(data_type)
       when column_name like '%KEY' then 'Number'
       when column_name like '%DATE' then 'Date'
       when column_name like '%TIME' then 'Time'
       else 'Text' 
       end as data_type,*//*
       trim(a.data_type) as data_type,
       case when a.obiee in ('1')
            then 'Yes'
            else 'No'
       end as frontend_obiee,
       trim(a.sub_domain_cd) as parent_id,
       trim(a.domain_cd) as grandparent_id,
       case
       when a.business_desc is not null then replace(replace(trim(a.business_desc),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>') 
       else replace(replace(trim(dbms_lob.substr(a.sub_domain_desc,32767)),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>') 
       end as business_description,
       replace(replace(trim(a.business_logic),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>')  as business_logic,
       case lower(trim(a.element_cd_status))
       when 'deprecated' then 'Yes'
       else 'No'
       end as deprecated,
       trim(a.element_cd_status) as element_cd_status,
       case trim(a.link_key)
          when '-'
          then ''
          when 'WIP'
          then ''
          when 'Need'
          then ''
          else trim(a.link_key)
       end  as active_element_key,
       rl.ref_link_json as reference_link_json,
       trim(a.element_cd_link) as active_element_link,
       replace(replace(trim(a.special_note),'<example>'||chr(10),'<div class="consolas">'),'</example>'||chr(10),'</div>')  as special_note,
       case trim(a.obiee)
       when '1' then 1
       else 0
       end as applicable_obiee,
       case trim(a.applicable_ttsh)
       when '1' then 1
       else 0
       end as applicable_ttsh,
       case trim(a.applicable_ktph)
       when '1' then 1
       else 0
       end as applicable_ktph,
       case trim(a.applicable_imh)
       when '1' then 1
       else 0
       end as applicable_imh,
       case trim(a.applicable_whc)
       when '1' then 1
       else 0
       end as applicable_whc,
       case trim(a.applicable_nhgp)
       when '1' then 1
       else 0
       end as applicable_nhgp,
       trim(a.master_code_list) as master_code_list,
       case
         when trim(a.master_code_list) = '1' 
         then case when trim(b.lookup_table) = '-' or b.lookup_table is null
                   then mc.master_code_table_name
                   else b.lookup_table
              end
       else '-'
       end as lookup_element_cd,
       trim(a.vocabulary) as vocabulary,
       trim(a.classification) as classification,
       trim(a.data_currency) as data_currency,
       trim(a.released_version) as released_version,
       trim(a.created_by) as created_by,
       to_char(a.created_date,'DD-Mon-YYYY') as created_date,
       trim(a.last_updated_by) as updated_by,
       to_char(a.last_update_date, 'DD-Mon-YYYY') as updated_date,
       trim(a.repository_source) as repository_source,
       trim(a.repository_table) as repository_table,
       trim(a.repository_field) as repository_field,
       trim(a.technical_desc) as technical_desc,
       trim(a.tx_type) as transformation_type,
       trim(a.load_type) as load_type,
       trim(a.load_frequency) as load_frequency,
       trim(a.data_type) as data_element_type,
       trim(a.technical_logic) as technical_logic,
       mc.master_code_table_name,
       a.biz_logic_file as biz_logic_attachment,
       regexp_replace(a.source_ref,'[,]+[ ]*','<br/>') as source_ref
from rft_xls_metadata_det a
left join RFT_XLS_POC_RELATIONSHIP b
    on a.element_cd = b.element_cd
left join (select distinct * from rft_xls_metadata_master_code) mc
    on trim(upper(a.element_cd)) = trim(upper(mc.element_cd))
left join rft_xls_poc_ref_link_json rl
    on a.element_cd = rl.element_cd
where trim(a.source_name) in ('ONCDM')
    and obiee in ('1','2','5')
order by a.domain_sort_key, a.sub_domain_sort_key, a.sort_key, a.domain_cd, a.sub_domain_cd, a.element_cd;
*/

-- Query Result
-- check relationship table. shall have no rows returned
SELECT * FROM rft_xls_poc_relationship WHERE Lookup_DataModel = 'Y' AND (lookup_table IS NULL OR source_table IS NULL);

/*
drop table RFT_XLS_POC_RS_Keys purge;
create table RFT_XLS_POC_RS_Keys 
(
    table_name varchar2(100) not null,
    col_name varchar2(100) not null,
    cardinality varchar2(1) not null,
    key_type varchar2(2) not null
);
*/


------------------------------------------------------------------------------------------------------------
/*drop table RFT_XLS_POC_RS purge;

create table RFT_XLS_POC_RS as
(
    select lookup_table, lookup_col
    from RFT_XLS_POC_RELATIONSHIP
    union
    select source_table, source_col
    from RFT_XLS_POC_RELATIONSHIP
) 
minus
(
    select table_name, col_name
    from RFT_XLS_POC_RS_KEYS
);


insert into RFT_XLS_POC_RS_KEYS
select a.lookup_table, a.lookup_col, case when b.table_name is null
                                          then 'N'
                                          else '1'
                                     end, 
                                     case when b.table_name is null
                                          then 'FK'
                                          else 'PK'
                                     end
from RFT_XLS_POC_RS a
inner join RFT_XLS_METADATA_CONSTRAINTS b
    on constraint_type = 'P'
    and upper(trim(a.lookup_table)) = upper(trim(b.table_name))
    and upper(trim(a.lookup_col)) = upper(trim(b.column_name))
where a.lookup_table is not null;

commit;

drop table RFT_XLS_POC_RS purge;

create table RFT_XLS_POC_RS as
(
    select lookup_table, lookup_col
    from RFT_XLS_POC_RELATIONSHIP
    union
    select source_table, source_col
    from RFT_XLS_POC_RELATIONSHIP
) 
minus
(
    select table_name, col_name
    from RFT_XLS_POC_RS_KEYS
);


insert into RFT_XLS_POC_RS_KEYS
select lookup_table, lookup_col, '1' as cardinality, 'PK' as Key_Type
from RFT_XLS_POC_RS
where lookup_table is not null
    and substr(trim(lookup_table),1,3) in ('DIM','MST','MSV');
    
commit;

insert into RFT_XLS_POC_RS_KEYS
select lookup_table, lookup_col, '1' as cardinality, 'PK' as Key_Type
from RFT_XLS_POC_RS
where lookup_table is not null
    and substr(trim(lookup_table),1,5) in ('V_DIM','V_MST');
    
commit;

drop table RFT_XLS_POC_RS purge;

create table RFT_XLS_POC_RS as
(
    select lookup_table, lookup_col
    from RFT_XLS_POC_RELATIONSHIP
    union
    select source_table, source_col
    from RFT_XLS_POC_RELATIONSHIP
) 
minus
(
    select table_name, col_name
    from RFT_XLS_POC_RS_KEYS
);


insert into RFT_XLS_POC_RS_KEYS
select a.lookup_table, a.lookup_col, 'N','FK'
from RFT_XLS_POC_RS a
left join RFT_XLS_METADATA_CONSTRAINTS b
    on constraint_type = 'P'
    and upper(trim(a.lookup_table)) = upper(trim(b.table_name))
    and upper(trim(a.lookup_col)) = upper(trim(b.column_name))
where a.lookup_table is not null;

commit;
*/


---------------------------------------------------------------------------------------------------------------------------------------
-- update lookup_key and source_col to both FK and RelationshIp_Key to N to N if same set occurs with different rows
/*drop table RFT_XLS_POC_RS_DIFF_FK_PK purge;

create table RFT_XLS_POC_RS_DIFF_FK_PK as
select source_table, source_col, lookup_table, lookup_col, lookup_key
from (
    select source_table, source_col, source_key, lookup_table, lookup_col, lookup_key
    from RFT_XLS_POC_RELATIONSHIP
    union 
    select lookup_table, lookup_col, lookup_key, source_table, source_col, source_key
    from RFT_XLS_POC_RELATIONSHIP
)
group by source_table, source_col, lookup_table, lookup_col, lookup_key
having count(1) > 1;

update RFT_XLS_POC_RELATIONSHIP a
set lookup_key = 'FK', source_key = 'FK', relationship_key = 'N to N'
WHERE EXISTS (
				SELECT b.lookup_table, b.lookup_col, b.source_table, b.source_col 
				FROM RFT_XLS_POC_RS_DIFF_FK_PK b
                WHERE a.lookup_table = b.lookup_table
					AND a.lookup_col = b.lookup_col
                    and a.source_table = b.source_table
                    and a.source_col = b.source_col
			 );   

commit;
*/

-- Query Result 1 - relationship
/*
select count(1)
from RFT_XLS_POC_RELATIONSHIP;
*/

/*
select *
from RFT_XLS_POC_RELATIONSHIP a
left join RFT_XLS_POC_RELATIONSHIP b
    on a.element_cd = b.element_cd
        and a.lookup_table = b.lookup_table
        and a.lookup_col = b.lookup_col
        and a.source_table = b.source_table
        and a.source_col = b.source_col
where b.lookup_table is null

rollback*/
/*
update RFT_XLS_POC_RELATIONSHIP a
set (lookup_key, source_key, relationship_key)
= (
    select c.key_type, d.key_type, c.cardinality || ' to ' || d.cardinality
    from RFT_XLS_POC_RELATIONSHIP b
    left join RFT_XLS_POC_RS_KEYS c
        on b.lookup_table = c.table_name
        and b.lookup_col = c.col_name
    left join RFT_XLS_POC_RS_KEYS d
        on b.source_table = d.table_name
        and b.source_col = d.col_name
    where a.element_cd = b.element_cd
        and a.lookup_table = b.lookup_table
        and a.lookup_col = b.lookup_col
        and a.source_table = b.source_table
        and a.source_col = b.source_col
    )
where exists (
    select c.key_type, d.key_type, c.cardinality || ' to ' || d.cardinality
    from RFT_XLS_POC_RELATIONSHIP b
    left join RFT_XLS_POC_RS_KEYS c
        on b.lookup_table = c.table_name
        and b.lookup_col = c.col_name
    left join RFT_XLS_POC_RS_KEYS d
        on b.source_table = d.table_name
        and b.source_col = d.col_name
    where a.element_cd = b.element_cd
        and a.lookup_table = b.lookup_table
        and a.lookup_col = b.lookup_col
        and a.source_table = b.source_table
        and a.source_col = b.source_col
);

commit;*/

-- Query Result 2
-- to double check that the records are inserted correctly as manually inserted and prone to error
-- no longer required as no longer manually inserted
/*select *
from 
(
    select a.*, case when b.table_name is null
                     then 'FK'
                     else 'PK'
                 end as key_t
    from RFT_XLS_POC_RS_KEYS a
    left join RFT_XLS_METADATA_CONSTRAINTS b
        on a.table_name = b.table_name
        and a.col_name = b.column_name
        and b.constraint_type = 'P'
)
where key_type <> KEY_T;*/

-- Query Result 3
-- to find those new table/col
-- must return no records else need to fill in  RFT_XLS_POC_RS_KEYS
-- no longer required
/*
(
    select lookup_table, lookup_col
    from RFT_XLS_POC_RELATIONSHIP
    union
    select source_table, source_col
    from RFT_XLS_POC_RELATIONSHIP
) 
minus
(
    select table_name, col_name
    from RFT_XLS_POC_RS_KEYS
);*/

-- Query Result 4
-- get the list of all code master table
/*
select distinct b.lookup_table
from (
    select *
    from rft_xls_metadata_det
    where dlwb in ('1','2') --obiee in ('1','2','5')
        and trim(upper(source_name)) = 'ONCDM'
        and master_code_list = '1'
) a
left join RFT_XLS_POC_RELATIONSHIP b
    on a.element_cd = b.element_cd
where lookup_table is not null
order by lookup_table;
*/

-- get all the master files
select distinct lookup_element_cd
from rft_xls_poc_element_table
where master_code_list = '1'
    and lookup_element_cd is not null
order by lookup_element_cd;

select *
from rft_xls_poc_element_table
where lookup_element_cd = 'DIM_TITLE_EPIC_ZC_PAT_TITLE';

-- check that master code table is correct
select b.physical_relationship, b.source_table, a.lookup_element_cd, a.data_element_id, udf_gen_master_code_source_table(c.lookup_table, b.source_table) as udf, a.*
from rft_xls_poc_element_table a
inner join rft_xls_metadata_det b
    on b.source_name = 'ONCDM'
    and b.dlwb in ('1','2','3')
    and a.data_element_id = b.element_cd
left join RFT_XLS_POC_RELATIONSHIP c
    on b.element_cd = c.element_cd
where a.lookup_element_cd <> udf_gen_master_code_source_table(b.source_table, c.lookup_table)
    and b.master_code_list = '1';
    
select *
from rft_xls_poc_element_table
where lookup_element_cd is null and master_code_list = '1';

update rft_xls_poc_element_table
set lookup_element_cd = 'a'
where MASTER_CODE_LIST = '1'
    and lookup_element_cd is null;
    
commit;

select distinct lookup_element_cd
from rft_xls_poc_element_table
where MASTER_CODE_LIST = '1'
order by lookup_element_cd;

select element_cd, name, lookup_element_cd
from rft_xls_poc_element_table
where MASTER_CODE_LIST = '1'
order by lookup_element_cd;


-- Query Result 5
/*
select a.*, b.lookup_table
from (
    select *
    from rft_xls_metadata_det
    where obiee in ('1','2','5')
        and trim(upper(source_name)) = 'ONCDM'
        and master_code_list = '1'
) a
left join RFT_XLS_POC_RELATIONSHIP b
    on a.element_cd = b.element_cd
where lookup_table is null;*/

-- get all attachment files
drop table tmp_biz_logic_attachment purge;

create table tmp_biz_logic_attachment as
select distinct element_cd, biz_element_name, biz_logic_file  as biz_logic_file
from rft_xls_metadata_det
where biz_logic_file is not null
    and source_name = 'ONCDM'
union
select distinct element_cd, biz_element_name, sub_domain_attached  as biz_logic_file
from rft_xls_metadata_det
where sub_domain_attached is not null
    and source_name = 'ONCDM'
union
select distinct element_cd, biz_element_name, domain_attached  as biz_logic_file
from rft_xls_metadata_det
where domain_attached is not null
    and source_name = 'ONCDM'
;

-- Query Result 6
/*
select distinct biz_logic_file
from tmp_biz_logic_attachment
order by biz_logic_file;*/

-- Query Result 7
select distinct biz_logic_file
from (
    select t.element_cd, 
           trim((regexp_substr(t.biz_logic_file,'[^,]+', 1, commas.column_value))) as biz_logic_file
    from tmp_biz_logic_attachment t,
        table(cast(multiset(select level from dual connect by level <= length(regexp_replace(t.biz_logic_file, '[^,]+')) + 1) as sys.odcinumberlist)) commas
    order by  element_cd
)
order by biz_logic_file;

select *
from RFT_XLS_POC_RELATIONSHIP
where trim(source_table) is null
    or trim(lookup_table) is null;

-- delete any relationship that does not have valid table name
delete
from RFT_XLS_POC_RELATIONSHIP
where trim(source_table) is null
    or trim(lookup_table) is null;

commit;

select *
from RFT_XLS_POC_RELATIONSHIP
where trim(source_table) = trim(lookup_table) 
    and trim(source_col) = trim(lookup_col)
    and trim(source_table) <> 'To be Updated';

delete
from RFT_XLS_POC_RELATIONSHIP
where trim(source_table) = trim(lookup_table) 
    and trim(source_col) = trim(lookup_col)
    and trim(source_table) <> 'To be Updated';
    
commit;


-- for FCT_CLINICAL_ORDER.ORDER_PROC_ID and
-- FCT_PRESCRIBED_MEDICATIONS.ORDER_MED_ID, set them to PK for lookup_key
update RFT_XLS_POC_RELATIONSHIP
set lookup_key = 'PK', relationship_key = '1 to N'
where upper(trim(lookup_table)) = 'FCT_CLINICAL_ORDER'
    and upper(trim(lookup_col)) = 'ORDER_PROC_ID';
    
commit;

update RFT_XLS_POC_RELATIONSHIP
set lookup_key = 'PK', relationship_key = '1 to N'
where upper(trim(lookup_table)) = 'FCT_PRESCRIBED_MEDICATIONS'
    and upper(trim(lookup_col)) = 'ORDER_MED_ID';   
    
commit;

-- delete any relationship 

-- Query Result 8
-- check that all with wordins attachment have attached
select *
from rft_xls_metadata_det
where biz_logic_file is null
    and (upper(business_logic) like '%ATTACHMENT%' or upper(business_desc) like '%ATTACHMENT%')
    and source_name = 'ONCDM'
    and dlwb in (1,2,3);
    
/*
select *
from rft_xls_metadata_det
where biz_logic_file is null
    and (upper(business_logic) like '%ATTACHMENT%' or upper(business_desc) like '%ATTACHMENT%')
    and source_name = 'ONCDM'
    and obiee in (1,2,5);
*/
    
-- Query Result 9
-- check that all with master_code_list = '1' have specified physical_relationship   
/*select *
from rft_xls_metadata_det
where dlwb in ('1','2')
    and master_code_list = '1'
    and nvl(trim(PHYSICAL_RELATIONSHIP),'-') = '-'
    and source_name = 'ONCDM';*/
    
/*select *
from rft_xls_metadata_det
where obiee in ('1','2','5')
    and master_code_list = '1'
    and nvl(trim(PHYSICAL_RELATIONSHIP),'-') = '-'
    and source_name = 'ONCDM';
*/

/*
select * from rft_xls_poc_element_table
where lookup_element_cd <> '-'
order by udf_gen_element_cd(*/

--select * from saybeetan.rft_dai_assign_element_stg
---------------------------------------------------------------------
/* Run below to generate xml files*/
/* Note: it is important to change the Encoding to UTF8, prior to export the xml file to handle special characters */

-- Query Result 10
-- poc_domain.xml (ONCDM)
select * 
from rft_xls_poc_domain_table
where domain_id not in ('IV');

-- poc_domain.xml (Interim View)
select * 
from rft_xls_poc_domain_table
where domain_id in ('IV');
--order by domain_id;

-- Query Result 11
-- poc_subdomain.xml (ONCDM)
select *
from rft_xls_poc_sub_domain_table
where parent_id not in ('IV');

-- poc_subdomain.xml (Interim View)
select *
from rft_xls_poc_sub_domain_table
where parent_id in ('IV');
--order by udf_gen_subdomain_cd(sub_domain_id, 5);

-- Query Result 12
-- poc_element.xml (ONCDM)
select *
from rft_xls_poc_element_table
where domain_cd not in ('IV')
-- added by NKL on 20260126. This is only required if there's updates done to the table as updates will mess up the order
order by domain_sort_key, sub_domain_sort_key, sort_key, domain_cd, sub_domain_cd, element_cd;

-- poc_element.xml (Interim View)
select *
from rft_xls_poc_element_table
where domain_cd in ('IV')
-- added by NKL on 20260126. This is only required if there's updates done to the table as updates will mess up the order
order by domain_sort_key, sub_domain_sort_key, sort_key, domain_cd, sub_domain_cd, element_cd;

-- end of addition
-- below line is no longer in use
--order by udf_gen_element_cd(data_element_id, 5, 10);

-- Query Result 13
-- poc_rs.xml (ONCDM)
select * 
from RFT_XLS_POC_RELATIONSHIP
where DOMAIN_CD not in ('IV')
order by element_cd;

-- poc_rs.xml (Interim View)
select * 
from RFT_XLS_POC_RELATIONSHIP
where DOMAIN_CD in ('IV')
order by element_cd;

/*
-- get all those needing master code
select  distinct(b.lookup_table) --, b.lookup_col, a.*
from (
    select *
    from rft_xls_metadata_det
    where obiee in ('1','2','5')
        and trim(upper(source_name)) = 'ONCDM'
        and master_code_list = '1'
) a
left join RFT_XLS_POC_RELATIONSHIP b
    on a.element_cd = b.element_cd;
*/
/*
drop table  RFT_XLS_POC_MAPPING purge;

select *
from RFT_XLS_POC_MAPPING*/

/*
call sp_grant_tables('WANLIM');
call sp_grant_tables('SAYBEETAN');
call sp_grant_tables('MEILINKOAY');
call sp_grant_tables('JSUKARDI');
call sp_grant_tables('NHGPPR');
*/
CREATE or replace TYPE tables_array AS VARRAY(20) OF varchar2(200);
/

SET SERVEROUTPUT ON;

show errors

declare
    p_schema_name varchar2(100) := 'saybeetan';
    p_table_name_lists tables_array;
    p_sql_stmt varchar2(4000);
begin
    p_table_name_lists := tables_array('rft_xls_metadata_det_appointment','rft_xls_metadata_det_clinicalcharting','rft_xls_metadata_det_common',
                                        'rft_xls_metadata_det_condition','rft_xls_metadata_det_financial','rft_xls_metadata_det_medication',
                                        'rft_xls_metadata_det_operation','rft_xls_metadata_det_person','rft_xls_metadata_det_procedure',
                                        'rft_xls_metadata_det_interim_vw');
                                        
    --p_table_name_lists := tables_array('rft_xls_metadata_det_operation_test');
  
   -- below is commented out as we only want to update the biz_element_cd once
   -- update biz_element_name for dlwb = '3'
   /*
   FOR i in 1 .. p_table_name_lists.count LOOP 
      dbms_output.put_line('Table: ' || p_table_name_lists(i)); 
      
      p_sql_stmt := 'update ' || p_schema_name || '.' || p_table_name_lists(i) || ' aaa
                     set aaa.biz_element_name = bbb.mod_name
                     from (
                        select  a.biz_element_name as name1, 
                                initcap(replace(case    when trim(upper(a.mod_rep_field)) = ''TO BE UPDATED''
                                                        then a.biz_element_name
                                                        when trim(upper(a.biz_element_name)) = ''WIP''
                                                        then trim(upper(a.biz_element_name)) || '' ('' || a.mod_rep_field ||'')''
                                                        when trim(upper(a.mod_rep_field)) = ''-''
                                                        then a.biz_element_name
                                                        else a.mod_rep_field
                                                end,'' '',''_'')) as mod_name,
                                a.mod_rep_field,
                                a.*
                        from (
                            select  aa.*, 
                                    case when aa.repository_field like ''%Structure%'' 
                                         then case  when instr(aa.repository_field, chr(10)) <= 1
                                                    then aa.biz_element_name
                                                    when instr(aa.repository_field, '','') > 0
                                                    then aa.biz_element_name
                                                    else substr(aa.repository_field, 1, instr(aa.repository_field, chr(10))-1)
                                              end
                                         else case when instr(aa.repository_field, '','') > 0
                                                   then aa.biz_element_name
                                                   else aa.repository_field
                                              end
                                    end as mod_rep_field
                            from ' || p_schema_name || '.' || p_table_name_lists(i) || ' aa
                        ) a 
                        inner join ' || p_schema_name || '.' || p_table_name_lists(i) || ' b
                            on a.element_cd = b.element_cd
                            and a.source_name = b.source_name
                        where b.dlwb in (''3'')
                            and b.source_name = ''ONCDM''
                     ) bbb
                     where aaa.element_cd = bbb.element_cd
                        and aaa.source_name = bbb.source_name';
                        
    execute immediate p_sql_stmt;
    execute immediate 'commit';                   
   END LOOP; 
   */

  
   -- update the data_element_sort_key for dlwb = '3'
   FOR i in 1 .. p_table_name_lists.count LOOP 
       dbms_output.put_line('Table: ' || p_table_name_lists(i)); 
       
       -- update all create by to ARIS IM
   
       p_sql_stmt := 'UPDATE ' || p_schema_name || '.' || p_table_name_lists(i) || ' set created_by = ''ARIS IM'' WHERE DLWB in (''1'',''2'',''3'') and source_name = ''ONCDM''';    
                        
       execute immediate p_sql_stmt;
       execute immediate 'commit'; 
       
       -- update all last update date to null if last update date is same as created date
   
       p_sql_stmt := 'UPDATE ' || p_schema_name || '.' || p_table_name_lists(i) || ' set LAST_UPDATED_BY = null, LAST_UPDATE_DATE = null WHERE DLWB in (''1'',''2'',''3'') and source_name = ''ONCDM'' and trunc(created_date) = trunc(last_update_date)';    
                        
       execute immediate p_sql_stmt;
       execute immediate 'commit'; 
       
       -- update all LAST_UPDATED_BY to ARIS IM if last_update_date is not null
   
       p_sql_stmt := 'UPDATE ' || p_schema_name || '.' || p_table_name_lists(i) || ' set  LAST_UPDATED_BY = ''ARIS IM'' WHERE DLWB in (''1'',''2'',''3'') and source_name = ''ONCDM'' and LAST_UPDATE_DATE is not null';    
                        
       execute immediate p_sql_stmt;
       execute immediate 'commit'; 
       
       -- update all LAST_UPDATED_BY to null if last_update_date is null
   
       p_sql_stmt := 'UPDATE ' || p_schema_name || '.' || p_table_name_lists(i) || ' set  LAST_UPDATED_BY = null WHERE DLWB in (''1'',''2'',''3'') and source_name = ''ONCDM'' and LAST_UPDATE_DATE is null';    
                        
       execute immediate p_sql_stmt;
       execute immediate 'commit'; 
       
       
       -- update the data_element name replacing space with _ for dlwb = '3'
       p_sql_stmt := 'UPDATE ' || p_schema_name || '.' || p_table_name_lists(i) || ' set biz_element_name = Initcap(replace(biz_element_name,'' '', ''_'')) WHERE DLWB = ''3''';    
                        
       execute immediate p_sql_stmt;
       execute immediate 'commit'; 
       
       -- do not populate data_element_sort_key for rft_xls_metadata_det_interim_vw table
       
       if  p_table_name_lists(i) <> 'rft_xls_metadata_det_interim_vw' then
       
       p_sql_stmt := 'MERGE INTO ' || p_schema_name || '.' || p_table_name_lists(i) || ' aa
                      USING (   
                        select a.element_cd, a.domain_cd, a.sub_domain_cd, a.source_name, rnum*10+8990 as data_element_sort_key
                        from ' || p_schema_name || '.' || p_table_name_lists(i) || ' a
                        inner join (
                            select  domain_cd, sub_domain_cd, element_cd, biz_element_name, source_name,
                                    row_number() over (  partition by domain_cd, sub_domain_cd
                                                         order by case when upper(trim(biz_element_name)) = ''SOURCE_SYSTEM''
                                                                       then 888888
                                                                       when upper(trim(biz_element_name)) = ''JOB_ID''
                                                                       then 888888
                                                                       when upper(trim(biz_element_name)) = ''DL_INSERT_DATE''
                                                                       then 888888
                                                                       when upper(trim(biz_element_name)) = ''DL_UPDATE_DATE''
                                                                       then 888888
                                                                       when upper(trim(biz_element_name)) = ''DL_INSERT_DATETIME''
                                                                       then 888888
                                                                       when upper(trim(biz_element_name)) = ''DL_UPDATE_DATETIME''
                                                                       then 888888
                                                                       else 1
                                                                  end asc, biz_element_name
                                                      ) as rnum
                            from '|| p_schema_name || '.' || p_table_name_lists(i) || '
                            where trim(dlwb) = ''3''
                                and trim(upper(source_name)) = ''ONCDM''
                        ) b
                        on a.element_cd = b.element_cd
                            and a.source_name = b.source_name
                      ) bb
                      ON (aa.element_cd = bb.element_cd and aa.domain_cd = bb.domain_cd and aa.sub_domain_cd = bb.sub_domain_cd and aa.source_name = bb.source_name)
                      WHEN MATCHED THEN
                        UPDATE SET aa.data_element_sort_key = bb.data_element_sort_key';
        
                        
       execute immediate p_sql_stmt;
       execute immediate 'commit'; 
       
       end if;
   END LOOP;
end;
/
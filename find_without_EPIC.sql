CREATE OR REPLACE TYPE tables_array AS VARRAY(20) OF VARCHAR2(200);
/
SET SERVEROUTPUT ON;
show errors

/*
This script will get any source system Ref not starting with EPIC
*/

DECLARE
    p_schema_name       VARCHAR2(100) := 'saybeetan';
    p_table_name_lists  tables_array;
    p_sql_stmt          VARCHAR2(4000);

    e_ptt_exists EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_ptt_exists, -32754);  -- ORA-32754

    e_name_exists EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_name_exists, -00955); -- ORA-00955
BEGIN
    p_table_name_lists := tables_array(
        'rft_xls_metadata_det_appointment','rft_xls_metadata_det_clinicalcharting','rft_xls_metadata_det_common',
        'rft_xls_metadata_det_condition','rft_xls_metadata_det_financial','rft_xls_metadata_det_medication',
        'rft_xls_metadata_det_operation','rft_xls_metadata_det_person','rft_xls_metadata_det_procedure',
        'rft_xls_metadata_det_interim_vw');

    -- 1. TRY TO CREATE THE PRIVATE TEMP TABLE
    BEGIN
        EXECUTE IMMEDIATE '
            CREATE PRIVATE TEMPORARY TABLE ORA$PTT_my_temp (
                element_cd    VARCHAR2(26),
                source_ref    VARCHAR2(256),
                biz_element_name VARCHAR2(128),
                single_source VARCHAR2(256),
                name          VARCHAR2(50)
            ) ON COMMIT PRESERVE DEFINITION';
        DBMS_OUTPUT.PUT_LINE('Table created successfully.');
    EXCEPTION
        WHEN e_ptt_exists OR e_name_exists THEN
            EXECUTE IMMEDIATE 'TRUNCATE TABLE ORA$PTT_my_temp';
            DBMS_OUTPUT.PUT_LINE('Table already exists, truncated instead.');
    END;

    FOR i IN 1 .. p_table_name_lists.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE('Table: ' || p_table_name_lists(i));

        p_sql_stmt := q'[INSERT INTO ORA$PTT_my_temp (element_cd, source_ref, biz_element_name, single_source)
        select element_cd, source_ref, biz_element_name, single_source
        from (
            select source_ref, element_cd, biz_element_name, trim(upper(split_row)) as single_source
            from (
                select a.element_cd, a.source_ref, a.biz_element_name,
                    REGEXP_SUBSTR(a.source_ref, '[^,]+', 1, LEVEL) AS split_row,
                    a.rowid rid
                from ]' || p_schema_name || '.' || p_table_name_lists(i) || q'[ a
                where a.source_ref is not null
                    and a.source_name = 'ONCDM'
                    and a.dlwb in ('1','2','3')
                CONNECT BY LEVEL <= REGEXP_COUNT(a.source_ref, '[^,]+')
                    AND PRIOR a.rowid = a.rowid
                    AND PRIOR sys_guid() IS NOT NULL
            )
        )
        where substr(single_source,1,4) <> 'EPIC'
        order by element_cd]';

        EXECUTE IMMEDIATE p_sql_stmt;
    END LOOP;

    COMMIT;  -- commit once, after all inserts — PTT rows purge on commit otherwise
END;
/

-- run this as a separate statement, not inside the PL/SQL block
SELECT * FROM ORA$PTT_my_temp;
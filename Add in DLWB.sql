create table saybeetan.rft_xls_metadata_det_common_20251031 as
select *
from saybeetan.rft_xls_metadata_det_common;

alter table saybeetan.rft_xls_metadata_det_common
add  DLWB VARCHAR2(128 BYTE);

truncate table saybeetan.rft_xls_metadata_det_common;

select distinct dlwb
from saybeetan.rft_xls_metadata_det_common;
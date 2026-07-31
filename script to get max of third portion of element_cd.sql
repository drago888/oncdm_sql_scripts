select sub_domain_cd, max(to_number(third_no)) as max_element_cd
from  
(
select sub_domain_cd as sd_cd, element_cd as e_cd, SUBSTR(element_cd, INSTR(element_cd, '_', 1, 2) + 1) as third_no, a.*
from  saybeetan.rft_xls_metadata_det_operation a
where length(SUBSTR(element_cd, INSTR(element_cd, '_', 1, 2) + 1)) < 4
order by sub_domain_cd, element_cd desc
)
group by sub_domain_cd
order by sub_domain_cd


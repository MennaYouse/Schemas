USE [Market]
GO

/****** Object:  StoredProcedure [silver].[dim_section_import]    Script Date: 15/12/2026 02:08:03 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE proc [silver].[dim_section_import]
as
begin
insert into silver.dim_section
(
[classes],
[section],
[arabic_name],
[english_name]
)
select
isnull(nullif([itemclass], ''), 0) as [itemclass],
isnull(nullif([section], ''), 0) as [section],
isnull(nullif([a_name], ''), 'n/a') as [arabic_name],
isnull(nullif([l_name] , ''), 'n/a') as [english_name]
from [bronze].[erp_sys_section]
end;
GO



USE [Market]
GO

/****** Object:  StoredProcedure [silver].[dim_branch_import]    Script Date: 15/12/2026 12:25:54 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create proc [silver].[dim_branch_import]
as 
begin
insert into silver.dim_branch
(
[branch],
[branchtype],
[arabic_name],
[english_name]
)
select 
isnull(nullif([branch], ''), 0) as [branch],
isnull(nullif([branchtype], ''), 0) as [branchtype],
isnull(nullif([a_name] , ''),'n/a') as [arabic_name],
isnull(nullif([l_name] , ''),'n/a') as [english_name]
from [bronze].[erp_sys_branch]
end;
GO



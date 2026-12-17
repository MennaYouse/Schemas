USE [Market]
GO

/****** Object:  StoredProcedure [silver].[dim_doctype_import]    Script Date: 17/12/2026 12:46:58 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create   proc [silver].[dim_doctype_import]
as
begin
insert into silver.dim_doctype
(
    [systemcode],
    [doctype],
    [arabic_name],
    [english_name]
)
select
   isnull(nullif([systemcode] , ''), 0) as [systemcode],
   isnull(nullif([doctype] , ''), 0) as [doctype],
   isnull(nullif([a_name] , ''), 'n/a') as [arabic_name],
   isnull(nullif([l_name] , ''), 'n/a') as [english_name]
   from [bronze].[erp_sys_doctype]
end;
GO



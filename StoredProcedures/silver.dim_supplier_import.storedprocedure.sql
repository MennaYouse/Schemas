USE [Market]
GO

/****** Object:  StoredProcedure [silver].[dim_supplier_import]    Script Date: 16/12/2026 01:53:30 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create   proc [silver].[dim_supplier_import]
as
begin
insert into silver.dim_supplier
(
   [supplierno],
   [arabic_name],
   [english_name]
)
select
isnull(nullif( supplierno , ''), 0) as supplierno,
isnull(nullif( a_name , ''), 'n/a') as arabic_name,
isnull(nullif( l_name , ''), 'n/a') as english_name
from bronze.erp_sys_supplier
end;
GO



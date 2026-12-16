USE [Market]
GO

/****** Object:  StoredProcedure [silver].[dim_supplier_cleanup]    Script Date: 16/12/2026 01:52:31 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create proc [silver].[dim_supplier_cleanup]
as
begin
truncate table silver.dim_supplier
end
GO



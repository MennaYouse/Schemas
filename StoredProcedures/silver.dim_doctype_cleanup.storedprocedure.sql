USE [Market]
GO

/****** Object:  StoredProcedure [silver].[dim_doctype_cleanup]    Script Date: 17/12/2026 12:45:44 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE proc [silver].[dim_doctype_cleanup]
as
begin
truncate table silver.dim_doctype
end;
GO



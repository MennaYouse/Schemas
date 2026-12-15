USE [Market]
GO

/****** Object:  StoredProcedure [silver].[dim_branch_cleanup]    Script Date: 15/12/2026 12:23:59 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create   procedure [silver].[dim_branch_cleanup]
as
begin 
truncate table silver.dim_branch
end
GO



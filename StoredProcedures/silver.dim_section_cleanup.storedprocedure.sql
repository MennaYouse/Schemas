USE [Market]
GO

/****** Object:  StoredProcedure [silver].[dim_section_cleanup]    Script Date: 15/12/2026 02:07:25 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create   procedure [silver].[dim_section_cleanup]
as
begin 
truncate table silver.dim_section
end
GO



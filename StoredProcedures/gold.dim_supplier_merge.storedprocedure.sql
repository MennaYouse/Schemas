USE [Market]
GO

/****** Object:  StoredProcedure [gold].[dim_supplier_merge]    Script Date: 16/12/2026 01:54:11 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create proc [gold].[dim_supplier_merge]
as
begin
     merge gold.dim_supplier as target
     using silver.dim_supplier as source
     
     on target.supplierno = source.supplierno

     when matched and
     target.arabic_name <> source.arabic_name
     or
     target.english_name <> source.english_name
     then update set 
     target.arabic_name = source.arabic_name,
     target.english_name = source.english_name,
     target.last_update = getdate()
     when not matched by target
     then
     insert (supplierno , arabic_name , english_name , last_update)
     values (source.supplierno , source.arabic_name , source.english_name , getdate());

end
GO



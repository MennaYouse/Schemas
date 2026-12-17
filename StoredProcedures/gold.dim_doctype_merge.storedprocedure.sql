USE [Market]
GO

/****** Object:  StoredProcedure [gold].[dim_doctype_merge]    Script Date: 17/12/2026 12:47:58 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create   proc [gold].[dim_doctype_merge]
as 
begin 
    merge gold.dim_doctype as target
    using silver.dim_doctype as source

    on target.systemcode = source.systemcode
    and
    target.doctype = source.doctype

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
    insert (systemcode , doctype , arabic_name , english_name , last_update)
    values (source.systemcode , source.doctype , source.arabic_name , source.english_name , getdate());
    
end;
GO



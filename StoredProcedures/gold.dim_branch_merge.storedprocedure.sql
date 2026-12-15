USE [Market]
GO

/****** Object:  StoredProcedure [gold].[dim_branch_merge]    Script Date: 15/12/2026 01:26:08 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create   proc [gold].[dim_branch_merge]
as 
begin
    merge gold.dim_branch as target
    using silver.dim_branch as source
    
    on target.branch = source.branch
    when matched and
    target.[branchtype] <> source.[branchtype]
    or
    target.[arabic_name] <> source.[arabic_name]
    or
    target.[english_name] <> source.[english_name]

    then update set
    target.[branchtype] = source.[branchtype],
    target.[arabic_name] = source.[arabic_name],
    target.[english_name] = source.[english_name],
    target.last_update = getdate()
    when not matched by target
    then
    insert ( branch ,[branchtype] ,[arabic_name] ,[english_name] ,last_update)
    values(source.branch ,source.[branchtype] ,source.[arabic_name] ,source.[english_name] ,getdate());
   
  end
GO



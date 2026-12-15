USE [Market]
GO

/****** Object:  StoredProcedure [gold].[dim_section_merge]    Script Date: 15/12/2026 02:44:06 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create   procedure [gold].[dim_section_merge]
as
begin
      merge gold.dim_section as  target 
      using silver.dim_section as  source

      on target.[classes] = source.[classes]
      and target.[section] = source.[section]

      when matched and
      target.[arabic_name] <> source.[arabic_name] or
      target.[english_name] <> source.[english_name]
      then update set
      target.[arabic_name] = source.[arabic_name],
      target.[english_name] = source.[english_name],
      target.last_update = getdate()
      when not matched by target 
      then
      insert ([classes],[section],[arabic_name],[english_name],[last_update])
      values (source.[classes],source.[section],source.[arabic_name],source.[english_name],getdate());
   
end


GO


